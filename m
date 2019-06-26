From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Steam:_unable_to_input_umlauts_and_=E2=82=AC?=
Date: Wed, 26 Jun 2019 22:01:20 +0000
Message-ID: <63832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63832
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't type öäüß€ in Steam (for example in store search box or chat).

Maybe related:

```
WARNING: setlocale('en_US.UTF-8') failed, using locale: 'C'. International characters may not work.
```
### Steps to reproduce

My localization settings: https://github.com/davidak/nixos-config/blob/master/services/localization.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.03.172979.8634c3b6199 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172979.8634c3b6199"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63832
