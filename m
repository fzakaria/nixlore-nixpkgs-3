From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running latest TextAdept gives "seg fault".
Date: Sat, 27 Apr 2019 01:52:21 +0000
Message-ID: <60299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60299
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running the textadept in `nixos-unstable` or `nixos-19.03` the only output is "Segmentation fault".  With `nixos-18.9` it works but is an old version.


### Steps to reproduce
Install textadept from either unstable or 19.3 and execute it with `textadept` in a terminal.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.113, HixOS, 18.09.2532.571b40d3f50 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix 2.1.3)`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60299
