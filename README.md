# DCRC LTSPICE models

This repository contains LTSPICE models for the DCRC phonon and charge circuit

## Twisted-pair model

The twisted pair model is built on example from Александр Бордодынов http://bordodynov.ltwiki.org/, using ladders of inductors and capacitors. The basic model is `twisted_pari/Twisted_pair64.asc`. In order to model the cross coupling between two twisted pair, another model is built: `twisted_pari/Twisted_pair16.asc`. The cross coupling is modeled as a capacitor between any two wires of the two twisted pair. 


Todo: measure the parameters of the twisted pair in use.

## Phonon

The most complete phonon circuit is in phonon_v1.3_dcrc_standalone.asc. It contains both the flux-locked loop, the ADC driver and the decimation boxcar filter. However, no cables are included in this circuit.

The twisted pair in phonon_v1.2 and phonon_v1.3 are outdated, and should be replaced by the new model.

### Phonon TES bias crosstalk

We are seeing a 1% crosstalk at CUTE and 10% crosstalk at NEXUS. Tes_bias_crosstalk_dcrc.asc contains simulation for thethis issue, although we could not reproduce the large crosstalk.

## Charge

`charge_v1.2.2-cable-new.asc` contains the latest charge circuit model. It uses the new twisted pair model. The parameters of twisted pair is estimated with 0.6mm wire diameter, 0.65mm distance and dielectric constant of 4. The parameters are close to what Sten used. For cross coupling between wires, I use 15pF/m which is roughly 1/10 of the capacitance within the pair. This should be measured later. 

`charge_v1.3.asc` is modified for time domain analysis. There is some issue with the THS4522/THS4521 model. TI provides the model for TINA-TI SPICE, and it works in TINA-TI, but fails to converge for transient analysis in LTSPICE. THS4522 related circuit is deleted in v1.3.

### Usage

Run the Open-loop freq response command (.ac dec 400 100 3Meg), click on the out node, change the view from Bode plot to Nyquist-loop.
