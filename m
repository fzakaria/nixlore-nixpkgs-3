From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio1 is crashing since 18.09
Date: Wed, 31 Oct 2018 15:44:22 +0000
Message-ID: <49530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49530
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since 18.09 I can't use bitwig-studio1 anymore. I'm currently investigating. I opened this ticket to get ideas and maybe help other people who have similar issues.

### Steps to reproduce

* start jack
* use bitwig-studio1 (only by mouse) => everything is fine
* press a key (like `tab` or `a`) => crash

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.git.06fb025 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(palo): `""`
 - channels(root): `"nixos-18.03.133245.d16a7abceb7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49530
