#!/bin/bash

##############################################################################
## Big Bang - Quick Audio Conversion Script                                 ##
##############################################################################
## Author:   Andy Thomas (https://and.yt)                                   ##
## Date:     27/07/2026                                                     ##
## Requires: ffmpeg                                                         ##
##############################################################################

format=s8
sampleRate=14110
channels=1
outputType=wav
inputRoot=./\!BigBang
outputRoot=./converted-audio/${outputType}

mkdir ${outputRoot}
mkdir ${outputRoot}/sound-${sampleRate}
mkdir ${outputRoot}/sounds-${sampleRate}

for f in adu bad bep boi brk bus col jmp laf mov pik pyc pyk scr tel; do
    echo "Converting sound/${f} -> /sound-${sampleRate}/${f}.${outputType}"
    ffmpeg -f $format -ar $sampleRate -ac ${channels} -i ${inputRoot}/sound/${f} -y ${outputRoot}/sound-${sampleRate}/${f}.${outputType} 2>/dev/null
done

for f in sa sb sc sd se; do
    echo "Converting sounds/${f} -> /sounds-${sampleRate}/${f}.${outputType}"
    ffmpeg -f $format -ar $sampleRate -ac ${channels} -i ${inputRoot}/sounds/${f} -y ${outputRoot}/sounds-${sampleRate}/${f}.${outputType} 2>/dev/null
done
