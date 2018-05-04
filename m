From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clementine: misses gstreamer plugins to play flac.
Date: Fri, 04 May 2018 06:25:14 +0000
Message-ID: <39960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39960
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clementine refuses to play FLAC files (in my case).

### Steps to reproduce

I'm on the latest `nixos-unstable`. Both `clementine` and `clementineUnfree` say:

> GStreamer could not create the element: pulsesink. Please make sure that you have installed all necessary GStreamer plugins (e.g. OGG and MP3)

whenever I try to play a file.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.09pre138871.af55a0c3002 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.09pre138871.af55a0c3002"`
 - channels(mark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39960
