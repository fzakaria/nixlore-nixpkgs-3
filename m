From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.34 -> 1.35
Date: Thu, 14 Jun 2018 13:45:25 +0000
Message-ID: <41998.c397301210@nixpkgs.nixlore.dev>
In-Reply-To: <41998@nixpkgs.nixlore.dev>
References: <41998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41998#issuecomment-397301210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41998&attempt_id=6202eac3-858e-4221-b9ba-6c39cdd5f158)

Attempted: libidn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y81p5gs06hc2w9y0wbr3i5aq7qh5b47f-libidn-1.35-info
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y81p5gs06hc2w9y0wbr3i5aq7qh5b47f-libidn-1.35-info
checking for references to /build in /nix/store/y81p5gs06hc2w9y0wbr3i5aq7qh5b47f-libidn-1.35-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/iws1p4iwda04348rbpva08g254h25ybb-libidn-1.35-devdoc
gzipping man pages under /nix/store/iws1p4iwda04348rbpva08g254h25ybb-libidn-1.35-devdoc/share/man/
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/iws1p4iwda04348rbpva08g254h25ybb-libidn-1.35-devdoc
checking for references to /build in /nix/store/iws1p4iwda04348rbpva08g254h25ybb-libidn-1.35-devdoc...
/nix/store/yl0fv5dxsp6lwq14c15nb356yay6z8si-libidn-1.35-bin
```
