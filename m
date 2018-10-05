From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Plasma_does_not_support_PulseAudio=E2=80=99s_module-gsettings?=
Date: Fri, 05 Oct 2018 21:46:34 +0000
Message-ID: <47938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't use virtual output device for output on all sound cards or automatically switching all running streams when a new output is available without it.

### Steps to reproduce
Use pulseaudio, attempt to do one of the above.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b, nixpkgs-19.03pre153206.f753852e11d"`
 - channels(okina): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47938
