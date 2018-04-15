From: "Andrei-Pozolotin" <Andrei-Pozolotin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refactor Eclipse
Date: Sun, 15 Apr 2018 17:58:44 +0000
Message-ID: <38972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38972
X-GitHub-Login: Andrei-Pozolotin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Guys (people contributed to `editors/eclipse` in the past):
@rycee rycee
@edolstra edolstra
@bjornfor bjornfor
@MarcWeber MarcWeber
@vcunat vcunat
@jerith666 jerith666
@goetzst goetzst
@muradu muradu
@svenkeidel svenkeidel
@Phreedom Phreedom
@qknight qknight
@ecarreras ecarreras
@zraexy zraexy
@volth volth
@tobias-hammerschmidt tobias-hammerschmidt
@rbvermaa rbvermaa
@pSub pSub
@MoritzMaxeiner MoritzMaxeiner
@bluescreen303 bluescreen303
@gounnoticed gounnoticed
@jtojnar jtojnar
@earldouglas earldouglas
@i-bot i-bot
@dguibert dguibert
@DamienCassou DamienCassou
@coreyoconnor coreyoconnor
@chris-martin chris-martin
@aske aske

2. Please consider refactoring `editors/eclipse`:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/eclipse

3. Motivation: missing features:
- runtime, dropin, product
- clean package name space
- modular package structure
- mirrors eclipse update sites
- supports nixpkgs overlays
- supports dropin dependency
- supports product inheritance
- automatically downloads oracle-jdk
- provisions eclipse default settings
- supports desktop item customization
- provides splash screen customization
- supports launching companion jdks/jres
- exposes installed applications for review
- enables many platform / version combinations

4. A prototype which provides missing features:
https://github.com/random-nixor/nixpkgs-eclipse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38972
