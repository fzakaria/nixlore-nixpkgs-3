From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {lib}mediainfo{-gui}: 0.7.82 -> 0.7.83
Date: Fri, 11 Mar 2016 22:22:09 +0000
Message-ID: <13847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13847
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Built and tested locally.

From the changelog:

``````
Version 0.7.83, 2016-02-29

  + HEVC: Maximum Content Light Level (MaxCLL) and Maximum Frame-Average
     Light Level (MaxFALL), metadata mandated by CEA-861.3 for HDR support
  + HEVC: Mastering display color primaries and luminance (based on SMPTE
    ST 2084), metadata mandated by CEA-861.3 for HDR support
  + HEVC: SMPTE ST 2048 and SMPTE ST 428-1 transfer characteristics
  + HEVC: Chroma subsampling location (indication of the location type
    described in the HEVC spec)
  + MPEG-TS: ATSC Modulation Mode (Analog, SCTE_mode_1 aka 64-QAM,
    SCTE_mode_2 aka 256-QAM, 8-VSB, 16-VSB)
  + #B981, MP4: support of buggy file having "hint" SubType
  x HLS: better handling of media playlists having EXT-X-BYTERANGE
    ```
``````

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13847
base-commit: a25d2a74664bd2519caf9141450efe85a96d63d5
