/*
This is an example startup file.
If you want to modify it, best copy it elsewhere to keep the git repository clean.

You can then load it by calling
"path/to/my/superdirt_startup.scd".load
from the supercollider startup file

The supercollider startup file is to be found in
Platform.userAppSupportDir +/+ "startup.scd",
or via the menu File > Open startup file
*/


(
s.reboot { // server options are only updated on reboot
	// configure the sound server: here you could add hardware specific options
	// see http://doc.sccode.org/Classes/ServerOptions.html
	s.options.numBuffers = 1024 * 256; // increase this if you need to load more samples
	s.options.memSize = 8192 * 32; // increase this if you get "alloc failed" messages
	s.options.numWireBufs = 2048; // increase this if you get "exceeded number of interconnect buffers" messages
	s.options.maxNodes = 1024 * 32; // increase this if you are getting drop outs and the message "too many nodes"
	s.options.numOutputBusChannels = 2; // set this to your hardware output channel size, if necessary
	s.options.numInputBusChannels = 2; // set this to your hardware output channel size, if necessary
	// boot the server and start SuperDirt
	s.waitForBoot {
		~dirt.stop; // stop any old ones, avoid duplicate dirt (if it is nil, this won't do anything)
		~dirt = SuperDirt(2, s); // two output channels, increase if you want to pan across more channels
		~dirt.loadSoundFiles;   // load samples (path containing a wildcard can be passed in)
		// for example: ~dirt.loadSoundFiles("/Users/myUserName/Dirt/samples/*");
		// s.sync; // optionally: wait for samples to be read
		~dirt.start(57120, 0 ! 30);   // start listening on port 57120, create two busses each sending audio to channel 0
		SuperDirt.default = ~dirt; // make this instance available in sclang (optional)

		// optional, needed for convenient access from sclang:
		(
			~d1 = ~dirt.orbits[0]; ~d2 = ~dirt.orbits[1]; ~d3 = ~dirt.orbits[2];
			~d4 = ~dirt.orbits[3]; ~d5 = ~dirt.orbits[4]; ~d6 = ~dirt.orbits[5];
			~d7 = ~dirt.orbits[6]; ~d8 = ~dirt.orbits[7]; ~d9 = ~dirt.orbits[8];
			~d10 = ~dirt.orbits[9]; ~d11 = ~dirt.orbits[10]; ~d12 = ~dirt.orbits[11];
			~d13 = ~dirt.orbits[12]; ~d14 = ~dirt.orbits[13]; ~d15 = ~dirt.orbits[14];
			~d16 = ~dirt.orbits[15]; ~d17 = ~dirt.orbits[16]; ~d18 = ~dirt.orbits[17];
			~d19 = ~dirt.orbits[18]; ~d20 = ~dirt.orbits[19]; ~d21 = ~dirt.orbits[20];
			~d22 = ~dirt.orbits[21]; ~d23 = ~dirt.orbits[22]; ~d24 = ~dirt.orbits[23];
			~d25 = ~dirt.orbits[24]; ~d26 = ~dirt.orbits[25]; ~d27 = ~dirt.orbits[26];
			~d28 = ~dirt.orbits[27]; ~d29 = ~dirt.orbits[28]; ~d30 = ~dirt.orbits[29];
		);

		// directly below here, in your own copy of this file, you could add further code that you want to call on startup
		// this makes sure the server and ~dirt are running
		// you can keep this separate and make it easier to switch between setups
		// by using "path/to/my/file.scd".load and if necessary commenting out different load statements
		// ...


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


		//SAMPLES
		(

			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Haskwave/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/OST Audio - Free Synthwave Drums/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/E-muDrumulator/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/KorgDDD-1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/LinnLinn9000/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/LinnLinnDrum/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/OberheimDMX/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/RolandR8/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/RolandTR-626/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/RolandTR-707/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/SCIDrumTraks/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/SimmonsSDSV/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/Synthwave Dojo - 80s Drum Machines/YamahaRX5/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AJKPercusyn/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AkaiLinn/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AkaiMPC60/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AkaiXR10/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AlesisHR16/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/AlesisSR16/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/BossDR110/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/BossDR220/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/BossDR55/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/BossDR550/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/BossDR660/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/CasioRZ1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/CasioSK1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/CasioVL1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/DoepferMS404/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/EmuDrumulator/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/EmuModular/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/EmuSP12/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgDDM110/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgKPR77/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgKR55/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgKRZ/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgM1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgMinipops/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgPoly800/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/KorgT3/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/Linn9000/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/LinnDrum/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/LinnLM1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/LinnLM2/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/MFB512/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/MoogConcertMateMG1/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/MPC1000/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/OberheimDMX/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RhodesPolaris/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RhythmAce/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandCompurhythm1000/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandCompurhythm78/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandCompurhythm8000/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandD110/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandD70/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandDDR30/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandJD990/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandMC202/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandMC303/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandMT32/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandR70/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandR8/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandS50/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandSH09/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandSystem100/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR505/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR606/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR626/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR707/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR727/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR808/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/RolandTR909/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SakataDPM48/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SequentialCircuitsDrumtracks/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SequentialCircuitsTom/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SergeModular/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SimmonsSDS400/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SimmonsSDS5/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/SoundmastersR88/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/UnivoxMicroRhythmer12/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/ViscoSpaceDrum/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/XdrumLM8953/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/YamahaRM50/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/YamahaRX21/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/YamahaRX5/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/YamahaRY30/*");
			~dirt.loadSoundFiles("D:/Programming/GitHub Projects/Haskwave/samples/tidal-drum-machines/machines/YamahaTG33/*");

		);

		//DJ FILTER FIX
		(
			SynthDef("dj-filter" ++ ~dirt.numChannels, { |out, djf|
				var signal = In.ar(out, ~dirt.numChannels);
				var hpf = djf.linexp(0.501, 1, 20, 20000);
				var lpf = djf.linexp(0, 0.499, 20, 20000);
				signal = Select.ar(djf > 0.5, [signal, RHPF.ar(signal, hpf)]);
				signal = Select.ar(djf < 0.5, [signal, RLPF.ar(signal, lpf)]);
				ReplaceOut.ar(out, signal);
			}, [\ir]).add;
		);

		//SIDECHAINING
		(

			~sidechains = Dictionary.new;

			~createSidechain = { |sourceOrbit, controlOrbit, slopeAbove, clampTime, relaxTime|
				var key, bus, ndefName;
				key = sourceOrbit.asString ++ "," ++ controlOrbit.asString;
				if (~sidechains[key].notNil) { ~deleteSidechain.(sourceOrbit, controlOrbit); };
				bus = Bus.audio(s, 2);
				~dirt.orbits[sourceOrbit].outBus = bus;
				ndefName = ("sidechain_" ++ sourceOrbit ++ "_" ++ controlOrbit).asSymbol;
				Ndef(ndefName, {
					var control = InBus.ar(~dirt.orbits[controlOrbit].dryBus, 2).sum;
					var source = InBus.ar(bus, 2);
					Compander.ar(
						source,
						control,
						thresh: 0.001,
						slopeBelow: 1,
						slopeAbove: slopeAbove,
						clampTime: clampTime,
						relaxTime: relaxTime
					);
				}).play;
				~sidechains[key] = (bus: bus, ndef: ndefName);
				("Created sidechain: orbit % controlled by orbit %".format(sourceOrbit, controlOrbit)).postln;
			};

			~deleteSidechain = { |sourceOrbit, controlOrbit|
				var key = sourceOrbit.asString ++ "," ++ controlOrbit.asString;
				var sidechain = ~sidechains[key];
				if (sidechain.notNil)
				{
					Ndef(sidechain[\ndef]).clear;
					~dirt.orbits[sourceOrbit].outBus = 0;
					sidechain[\bus].free;
					~sidechains.removeAt(key);
					("Deleted sidechain: orbit % controlled by orbit %".format(sourceOrbit, controlOrbit)).postln;
				};
			};

			~clearSidechains = {
				var orbits, sourceOrbit, controlOrbit;
				var keys = ~sidechains.keys;
				keys.do { |key|
					orbits = key.split($,);
					sourceOrbit = orbits[0].asInteger;
					controlOrbit = orbits[1].asInteger;
					~deleteSidechain.(sourceOrbit, controlOrbit)
				};
				~sidechains.clear;
				("Cleared sidechains").postln;
			};

			OSCdef(\createSidechain, { |msg|
				var sourceOrbit = msg[1];
				var controlOrbit = msg[2];
				var slopeAbove = msg[3] ? 0.5;
				var clampTime = msg[4] ? 0.05;
				var relaxTime = msg[5] ? 0.1;
				~createSidechain.(sourceOrbit, controlOrbit, slopeAbove, clampTime, relaxTime);
			}, '/createSidechain');

			OSCdef(\deleteSidechain, { |msg|
				var sourceOrbit = msg[1];
				var controlOrbit = msg[2];
				~deleteSidechain.(sourceOrbit, controlOrbit);
			}, '/deleteSidechain');

			OSCdef(\clearSidechains, { |msg|
				~clearSidechains.();
			}, '/clearSidechains');

		);

		//SYNTHESIZERS
		(

			SynthDef(\moogan, { |out, pan, accelerate, freq, speed, decay=0, sustain=1, waveform=0, unison=1, detune1=0, detune2=0, scatter1=0, scatter2=0, lfo=1, rate=1, resonance=0.25, instability=0, phase=0, pulse=0.5|

				var env = EnvGen.ar(Env.pairs([[0,0], [0.05,1], [0.2,1-decay], [0.95,1-decay], [1,0]], -3), timeScale:sustain, doneAction:2);

				var frequency = freq * DirtFreqScale.kr(speed, accelerate, sustain);

				var divisions = max(unison - 1, 1);
				var middle = divisions / 2;

				var detuneLeft = 1 - (detune1 / 2);
				var detuneStep = detune1 / divisions;
				var detuneMultipliers = Array.fill(16, { |i|
					var skewLeft = i < middle;
					var skewRight = i > middle;
					detuneLeft + (detuneStep * i) - (skewLeft * detune2) + (skewRight * detune2);
				});

				var scScatter1 = scatter1 * 2; //Pan2 is from -1 to 1
				var scatterLeft = 0 - (scScatter1 / 2);
				var scatterStep = scScatter1 / divisions;
				var scatterValues = Array.fill(16, { |i|
					var skewLeft = i < middle;
					var skewRight = i > middle;
					scatterLeft + (scatterStep * i) - (skewLeft * scatter2) + (skewRight * scatter2);
				});

				var harmonicsMultiplier = Select.kr(waveform, [1, 10, 10, 10]); //sine waves have no harmonics above base frequency
				var lowerLFO = min(frequency * harmonicsMultiplier, 22000);
				var upperLFO = min(lowerLFO * (lfo + 1), 22000);

				var halfInstability = instability / 2;

				var input = (1 / unison) * Mix.arFill(16, { |i|
					var active = i < unison;
					Pan2.ar(
						(Select.ar(waveform, [
							SinOsc.ar(frequency * detuneMultipliers[i], phase + (Rand(-1, 1) * halfInstability)),
							LFTri.ar(frequency * detuneMultipliers[i], phase + (Rand(-1, 1) * halfInstability)),
							Pulse.ar(frequency * detuneMultipliers[i], pulse + (Rand(-1, 1) * halfInstability)),
							SawDPW.ar(frequency * detuneMultipliers[i], phase + (Rand(-1, 1) * halfInstability))
						])) * active,
						scatterValues[i]
					);
				});

				var oscillation = Select.kr(waveform, [
					SinOsc.kr(frequency / 64 * rate, 0).range(lowerLFO, upperLFO),
					LFTri.kr(frequency / 64 * rate, 0.5).range(lowerLFO, upperLFO),
					SinOsc.kr(frequency / 64 * rate, 0).range(lowerLFO, upperLFO),
					LFTri.kr(frequency / 64 * rate, 0.5).range(lowerLFO, upperLFO)
				]);

				var sound = MoogFF.ar(input, oscillation, resonance * 4);
				sound = sound.tanh * 2;

				Out.ar(out, DirtPan.ar(sound, ~dirt.numChannels, pan, env));

			}).add;

		)


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


	};

	s.latency = 0.3; // increase this if you get "late" messages

};
);
