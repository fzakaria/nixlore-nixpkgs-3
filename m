From: "KirinDave" <KirinDave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package `dhall-text` fails build
Date: Wed, 11 Jul 2018 17:39:16 +0000
Message-ID: <43375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43375
X-GitHub-Login: KirinDave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently when requesting the package `dhall-text` be installed, it fails at build with the following error:
````
Setup: Encountered missing dependencies:
dhall >=1.14.0 && <1.15
````
This is most likely bcause the dhall package itself is substantially out-of-date.

### Steps to reproduce

`nix-env -i dhall-text

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43-05062-g1048e72698de, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(redacted): `"nixpkgs-18.09pre144939.14a9ca27e69"`
 - nixpkgs: `/home/redacted/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43375
