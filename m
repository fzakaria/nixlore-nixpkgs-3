From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zorba glib-2.0 not found
Date: Sun, 22 Oct 2017 10:48:49 +0000
Message-ID: <30683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30683
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'am trying to package zorba(http://www.zorba.io/documentation/latest/zorba/build/build_prerequisites/)
in the configurePhase i get the error
`configure:` error: glib-2.0 not found or version too old (must be >= 2.12)
I've already tried to add glib to nativebuildInputs


### Steps to reproduce
run nix-build with (https://github.com/StillerHarpo/nixbuilds/blob/master/zorba/default.nix) in folder


## Technical details

* System: 17.03.1820.a0e6a891ee (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1820.a0e6a891ee"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30683
