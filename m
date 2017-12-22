From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?skype_=E2=80=94_wrong_.deb_or_sha256?=
Date: Fri, 22 Dec 2017 14:25:15 +0000
Message-ID: <32977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32977
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

output path ‘/nix/store/pa5n2mwv63hz3f9l6ij8kig0sycrxx22-skypeforlinux_5.5.0.1_amd64.deb’ has sha256 hash ‘0hj2k61wmxkjhj9gnj24js4r5ahzc254v1ym144q49sbk8dsr0y5’ when ‘1r65qlsjwp0n0fmlhvbp71h03b3x73r26jk9f4q687sjqnzmkvcr’ was expected

### Steps to reproduce

Just try to install skype.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2430.ed3b1bc8448"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32977
