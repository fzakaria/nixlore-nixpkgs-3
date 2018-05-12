From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: 0.5.3 -> 0.5.4
Date: Sat, 12 May 2018 21:36:31 +0000
Message-ID: <40398.c388584751@nixpkgs.nixlore.dev>
In-Reply-To: <40398@nixpkgs.nixlore.dev>
References: <40398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40398#issuecomment-388584751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40398&attempt_id=78cc7845-fb9b-4755-a528-27c108723a01)

Attempted: rtl-sdr

Partial log (click to expand)
```
-- Installing: /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/bin/rtl_fm
-- Installing: /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/bin/rtl_eeprom
-- Installing: /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/bin/rtl_adsb
-- Installing: /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/bin/rtl_power
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/lib  /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/bin
patching script interpreter paths in /nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4
/nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4/lib/librtlsdr.0.5.4.dylib: fixing dylib
/nix/store/cm95pbj68kfrlhxgawsc7n7cxlbnyhm0-rtl-sdr-0.5.4
```
