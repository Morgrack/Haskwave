
import wave
import struct
from pathlib import Path

# ----------------------------------
# SETTINGS
# ----------------------------------

INPUT_FOLDER = Path("03-Electric Set-02")
OUTPUT_FOLDER = Path("03-Electric Set-02 OUTPUT")

SAMPLE_RATE = 24000

# ----------------------------------
# INVERTED MU-LAW DECODER
# ----------------------------------

def decode_inverted_mulaw(value):

    sign = value & 0x80
    exponent = (value >> 4) & 0x07
    mantissa = value & 0x0F

    sample = ((mantissa << 3) + 0x84) << exponent
    sample -= 0x84

    if sign:
        sample = -sample

    return sample


# ----------------------------------
# CONVERT FILES
# ----------------------------------

OUTPUT_FOLDER.mkdir(exist_ok=True)

for bin_file in INPUT_FOLDER.glob("*.bin"):

    data = bin_file.read_bytes()

    # Remove trailing padding.
    # 0x00 and 0x80 are silence codes
    # in this inverted encoding.

    end = len(data)

    while end > 0 and data[end - 1] in (0x00, 0x80):
        end -= 1

    audio_data = data[:end]

    # Decode the audio data

    pcm = [
        decode_inverted_mulaw(b)
        for b in audio_data
    ]

    # Create WAV file

    output_file = OUTPUT_FOLDER / (
        bin_file.stem + ".wav"
    )

    with wave.open(str(output_file), "wb") as wav:

        wav.setnchannels(1)
        wav.setsampwidth(2)
        wav.setframerate(SAMPLE_RATE)

        wav.writeframes(
            struct.pack(
                "<" + "h" * len(pcm),
                *pcm
            )
        )

    print(
        f"Converted {bin_file.name} "
        f"-> {output_file.name}"
    )

print("All conversions complete!")
