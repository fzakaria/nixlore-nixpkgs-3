From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please make TravisCI test that the manual builds
Date: Sat, 30 Apr 2016 14:52:45 +0000
Message-ID: <15109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15109
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ie. This PR should not have passed [here](https://travis-ci.org/NixOS/nixpkgs/builds/126729080)
([this is the fix](https://github.com/NixOS/nixpkgs/pull/15105) for that PR btw)

Travis should probably execute something like this 
`nix-build /etc/nixos/nixpkgs/nixos/release.nix -A manual.x86_64-linux`
(command is from: [/etc/nixos/nixpkgs/nixos/doc/manual/README](https://github.com/NixOS/nixpkgs/blob/15bb4c20e614ed6835c59c7c9101ee59eacbe473/nixos/doc/manual/README) )

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15109
