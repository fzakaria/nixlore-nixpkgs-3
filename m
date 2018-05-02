From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-devedition-bin Flash and Widevine DRM not working
Date: Wed, 02 May 2018 03:21:41 +0000
Message-ID: <39845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39845
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot play Flash videos or DRM content with Widevine.

### Steps to reproduce

1. Install `firefox-devedition-bin`
2. Browse to https://bitmovin.com/mpeg-dash-hls-drm-test-player/ for Widevine video test and observe video cannot be played.
3. Browse to http://get.adobe.com/flashplayer/about/ and enabled flashplayer when prompt.  Observe that there are no validation on a successful install.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.5, NixOS, 18.09pre138687.1b1be29bf82 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.09pre138687.1b1be29bf82"`
 - channels(bill): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39845
