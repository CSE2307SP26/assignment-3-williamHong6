#!/bin/bash

expected="$(pwd)/$1"
out="$2"

while read key
do
  git clone "https://github.com/CSE2307SP26/$key.git" &>/dev/null

  if [ ! -d "$key" ]; then
    echo "$key 0"
    continue
  fi

  cd "$key" || { echo "$key 0"; continue; }

  commit=$(git rev-list -1 --before="2026-02-12 10:00:00 -0600" origin/cipher)
  if [ -z "$commit" ]; then
    echo "$key 0"
    cd ..
    continue
  fi

  git checkout "$commit" &>/dev/null

  javac Cipher.java 
  if [ $? -ne 0 ]; then
    echo "$key 0"
    cd ..
    continue
  fi

  rm -f "$out"
  java Cipher > "$out" 

  if [ ! -f "$out" ]; then
    echo "$key 0"
  else
    diff -q "$expected" "$out" &>/dev/null

    if [ $? -eq 0 ]; then
      echo "$key 1"
    else
      echo "$key 0"
    fi
  fi


  cd ..
done



