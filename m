From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackage.seewave can't find libsndfile
Date: Thu, 10 Nov 2016 08:48:54 +0000
Message-ID: <20308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20308
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description



### Steps to reproduce
Add in nix-shell rPackages.seewave and nix-shell it


## Technical details
stft.c:3:61: fatal error: sndfile.h not found

* System: 16.09.940.8a5c376
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.940.8a5c376

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20308
