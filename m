From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _module in json for options
Date: Sun, 29 Jan 2017 12:34:44 +0000
Message-ID: <22258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22258
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I generated a json file from a nix expression for some options for a service (my program accepts a JSON configuration file). https://gist.github.com/nhooyr/dee280772f1e12e05d1ec8f6fe0e360f. JSON, then the nix expression and then the module. what's with all the _module stuff for array sets?

### Steps to reproduce
1. create a module with an option that is an array of sets
2. take the nix expression for the options for that module and turn it into JSON

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03pre99759.f66d782 (Gorilla)
* Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03pre99759.f66d782"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22258
