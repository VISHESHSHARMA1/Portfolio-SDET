#!/usr/bin/env bash
# Run from the portfolio folder:  bash get-logos.sh   (needs internet)
mkdir -p assets/icons/tech; cd assets/icons/tech
get(){ # slug color filename
 if curl -fsSL "https://cdn.simpleicons.org/$1/$2" -o "$3.svg" 2>/dev/null && grep -q "<svg" "$3.svg"; then echo "OK   $3.svg"; else rm -f "$3.svg"; echo "FAIL $3.svg  <- download manually and save with this exact name"; fi; }
get selenium 43B02A selenium; get python 3776AB python; get postman FF6C37 postman; get pytest 0A9EDC pytest
get github 181717 github; get mysql 4479A1 mysql; get apachemaven C71A36 apachemaven
get java E76F00 java || true; [ -f java.svg ] || get openjdk E76F00 java   # 'java' slug returned an error when tested
get restassured 5A9E6F restassured                                          # this slug returned an error when tested
