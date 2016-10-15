From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.png broken
Date: Sat, 15 Oct 2016 14:33:22 +0000
Message-ID: <19580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19580
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

rPackages.png doesnt build on nixos-unstable
### Steps to reproduce

`nix-build '<nixpkgs>' -A rPackages.png`
## Technical details

the fix: https://gist.github.com/cleverca22/377e2d7b2f01fe8197a78f36f0209887

but i dont have experience with how nixpkgs handles rPackages, dont know how to make it into a PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19580
