#!/bin/bash

set -e

# Add Temurin, from https://adoptium.net/installation/linux
sudo apt-get update
sudo apt install -y wget apt-transport-https gpg
wget -qO - https://packages.adoptium.net/artifactory/api/gpg/key/public | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/adoptium.gpg > /dev/null
echo "deb https://packages.adoptium.net/artifactory/deb $(awk -F= '/^VERSION_CODENAME/{print$2}' /etc/os-release) main" | sudo tee /etc/apt/sources.list.d/adoptium.list

# Install JDKs
sudo apt-get update
sudo apt-get install -y temurin-8-jdk temurin-11-jdk temurin-17-jdk temurin-21-jdk temurin-25-jdk

# Install Maven
sudo apt-get install -y maven

# Setup toolchains.xml
echo "Setting up $HOME/.m2/toolchains.xml"
mkdir "$HOME/.m2/"
cp ./.devcontainer/toolchains.xml "$HOME/.m2/toolchains.xml"
