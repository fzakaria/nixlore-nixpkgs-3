From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird memory leak.
Date: Wed, 28 Feb 2018 02:37:38 +0000
Message-ID: <35963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm not entirely sure what the issue is, I can't find anything in top that's showing this much memory usage, and all I have open is firefox, deluge, and a few other processes, which even if I close them the leak stays.
This only happens on NixOS, both stable and unstable, and I wish I could give more details but I'm unsure as what to give. I suspect it might have to do with the AMDGPU driver or X, but I'm probably wrong.

![screenshot_20180227_203341](https://user-images.githubusercontent.com/30435868/36766997-f118b240-1bfd-11e8-8de8-ba8456fc3171.png)

### Steps to reproduce
No idea.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3, nixpkgs-18.03pre129212.098c7f3d945"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35963
