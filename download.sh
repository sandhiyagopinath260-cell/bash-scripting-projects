#!/bin/bash
echo "Enter file link to download:"
read link
echo "Downloading..."
wget "$link"
echo "Download Complete!"
