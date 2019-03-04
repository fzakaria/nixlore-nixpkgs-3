From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 19.03 manual does not note changes to kernel configuration
Date: Mon, 04 Mar 2019 15:20:24 +0000
Message-ID: <56827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56827
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was going to test out NixOS 19.03 (`nixos-19.03`) after reading the release notes.
I stumbled upon an issue similar to https://github.com/NixOS/nixpkgs/issues/55415.
This seems to be a backwards-incompatible change, and is not noted in the release notes for 19.03.

### Steps to reproduce
Same as https://github.com/NixOS/nixpkgs/issues/55415.

The release notes in the manual: https://github.com/NixOS/nixpkgs/blob/768336a74b95f24c7b33daf8905bd822be03c78e/nixos/doc/manual/release-notes/rl-1903.xml
Search for "linux", "kernel" or "structuredExtraConfig" and find nothing.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.26, NixOS, 18.09.2292.4c0be408155 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03.170684.07e2b59812d, nixos-unstable-19.09pre171582.26d8a8c0eb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56827
