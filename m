From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch fails, virtual console-related?
Date: Thu, 16 Feb 2017 22:02:12 +0000
Message-ID: <22884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22884
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running `nixos-rebuild switch` fails and gives me some errors. I believe this has been happening since I upgraded to the unstable channel a week or two ago.

Here is the error: https://hastebin.com/awiboqanuw.sql
and here is my configuration.nix as well: http://sprunge.us/NZDX


### Steps to reproduce
Not sure. I guess perhaps install the same packages as me and try a rebuild.


## Technical details

* System: 17.03pre100896.4450327 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre100896.4450327"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22884
