************************************
** Library name: SLAC
** Cell name: preampcirc_current
** View name: schematic
** Author: Anirban Chatterjee
** achatter@stanford.edu
***********************************

***************************** Model files *********************************
.inc "LT1677.lib"
.inc "SSM2212.cir"
.MODEL HEMT NJF (Beta=0.4855 Lambda=3.142 Vto=-0.140 Pb=0.7 cgs=22p cgd=22p)
***************************************************************************
************************ Power supplies **************************
*v1 vdcminus3 0 pulse(0 -3  100m 100m 100m 1 1.2)
*v2 vdc3 0 pulse(0 3 100m 100m 100m 1 1.2)
v1 vdcminus3 0 -3
v2 vdc3 0 3
*********************************************************************

R1 vdc3 1 100
C1 1 0 100u
C4 1 0 100n
R110 1 114 100
C210 114 2 10n
R2 1 2 1.6k
C21 6 0 100n
R6 1 6 3.3k
R7 6 0 3.3k
R12 7 6 1k
C10 8 7 100p
R32 15 2 1k
R44 8 3 1k
R3 1 5 1.6k
R10 1 9 100
C20 9 5 10n
R4 1 10 3.3k
R5 10 0 3.3k
C8 10 0 100n
R41 13b 5 1k
Vnoise 13b 13 dc=0
R40 11 10 1k
C22 11 12 20p
R22 12 qfb0 1k
R13 14 0 700
Rmeg qfb0 gate 320e6
Cpic qfb0 gate 1.2p

xu1 15 7 1 vdcminus3 8 LT1677
*Rshort 2 3 0
xu2 13 11 1 vdcminus3 12 LT1677
xu3 5 3 4 14 3 2 SSM2212
*Rdrain 4 0 120
j1 4 gate 0 hemt 
*Csensor gate 0 250e-12 dtemp=-296

*Rvolt qfb0 0 10e6

***************** Stimulus for step analysis**************************
vpulse vstim 0 DC=1 AC 1 PULSE 0 10m 200u 1u 1u 15.5m 16m
Rstim1 vstim 0 50
Rstim2 vstim vstimb 1k
cstim vstimb gate 5e-12 dtemp=-296
Rdave vstimb 0 50 dtemp=-296
**********************************************************************

*********** Transient setup*******************************************
.tran 0.01m 1m
**********************************************************************

*********** AC setup**************************************************
.ac dec 10 10m 50e6
**********************************************************************

********* Noise setup ************************************************
.noise v(12) vnoise
.print inoise onoise
**********************************************************************

.temp 27
.op
.option post brief nomod
.end
