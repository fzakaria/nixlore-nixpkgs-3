From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adobe Blank selected over sensible fallback fonts
Date: Sun, 23 Sep 2018 11:05:41 +0000
Message-ID: <47213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47213
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Adobe Blank appears to be prioritised over some fonts by default. Having a blank font be selected over fallback fonts leads to glyphs not rendering unexpectedly.

### Steps to reproduce

Install `google-fonts` and `noto-fonts-cjk`. For instance, the character `傻` will not render, as Adobe Blank is selected for it.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.9, NixOS, 19.03pre153134.e372ab46265 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre153134.e372ab46265, nixos-stable-18.03.133245.d16a7abceb7"`
 - channels(tk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47213
