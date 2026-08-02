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
v1 9 0 pulse(0 -3  100m 100m 100m 1 1.6)
v2 1 0 DC=3 pulse(0 3 100m 100m 100m 1 1.6)
*v1 9 0 dc -3
*v2 1 0 dc 3
*********************************************************************

R501 1 2 50
C304 2 0 100n
C301 2 0 100u
R302 2 3 1.65k
R303 3 8 1.55k
R300 2 4 3.3k
R301 4 0 3.3k
*C300 4 0 1n
*C500 4 0 1u
R404 5 6 20e3
C402 6 0 10e-9
Rg 6 7 320e6 dtemp=-296
Cg 6 7 1.2e-12 dtemp=-296

***
*Rnew 4 44 0

***
*C222 44 55 0.1n
*R222 55 5 3e6

xu1 3 4 2 9 5 LT1677
j1 8 7 0 hemt
*Csensor 7 0 250e-12

***************** Stimulus for step analysis**************************
*vpulse vstim 0 DC=1 AC 1 PULSE 0 10m 200u 1u 1u 15.5m 16m
*Rstim1 vstim 0 50
*Rstim2 vstim vstimb 1k
*cstim vstimb 7 10e-12
**********************************************************************

*********** Transient setup*******************************************
.tran 1m 1
**********************************************************************

*.ac dec 10 100 10e6
*.noise v(5) vpulse
*.print inoise onoise

.temp 27
.op
.option post brief nomod
.end


