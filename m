From: "svejcik" <svejcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neo4j permissions fail on config, log, and data directories
Date: Thu, 05 Jan 2017 20:24:41 +0000
Message-ID: <21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21688
X-GitHub-Login: svejcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Starting neo4j after nix-env -i fails due to systems (non-user) permissions on volatile directories, conf, var, data

### Steps to reproduce
neo4j start

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21688
