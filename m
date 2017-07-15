From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS-17.03: mathematica 11.0.1 broken
Date: Sat, 15 Jul 2017 13:04:18 +0000
Message-ID: <27401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27401
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Mathematica fails to start.

### Steps to reproduce
`$ nix-env -i mathematica`
....
`$ mathematica`
`/nix/store/g7nd2syi8fdd1hf0kx3bsivmiasws3jj-mathematica-11.0.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica: /nix/store/g7nd2syi8fdd1hf0kx3bsivmiasws3jj-mathematica-11.0.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libz.so.1: version 'ZLIB_1.2.9' not found (required by /nix/store/12sh2w6gq9wg6fhj0dbpd2g3qmp65nl8-libpng-apng-1.6.28/lib/libpng16.so.16)`

## Technical details

* System: NixOS: 17.03.1517.849b5a5193 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1517.849b5a5193
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27401
