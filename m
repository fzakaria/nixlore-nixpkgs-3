From: "michaeljones" <michaeljones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to latest rust snapshot
Date: Wed, 19 Nov 2014 22:08:30 +0000
Message-ID: <5056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5056
X-GitHub-Login: michaeljones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

A new rust snapshot has landed. I'm keen to help with a pull request for this if I can be fast enough but I thought I'd make an issue here. The details are in [this commit](https://github.com/rust-lang/rust/commit/bfaa7bcab3459907014c31d3bf980f65ccd14b08). 

I'm not sure how to generate the `fetchgit` `sha256` aside from try it with the old one and see what the error message says it actually is. Doesn't seem super secure though!

The file to update it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rustc/head.nix

Regards,
Michael

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5056
