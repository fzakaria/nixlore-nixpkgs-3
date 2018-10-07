From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mu doesn't contain the binaries msg2pdf or mug
Date: Sun, 07 Oct 2018 15:15:22 +0000
Message-ID: <48005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48005
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`mu` doesn't package msg2pdf or mug.


### Steps to reproduce

Install mu. Look in the bin folder, which should contain msg2pdf and mug (according to the nix expression)


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.783.299814b385d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(simendsjo): `""`
 - channels(root): `"nixos-18.09.783.299814b385d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48005
