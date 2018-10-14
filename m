From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.15 -> 2.16
Date: Sun, 14 Oct 2018 14:45:19 +0000
Message-ID: <48412.c429632175@nixpkgs.nixlore.dev>
In-Reply-To: <48412@nixpkgs.nixlore.dev>
References: <48412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48412#issuecomment-429632175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48412&attempt_id=18f5b2fa-7b95-4916-8689-46a388ffe417)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16
shrinking /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16/lib/libmpdclient.so.2.16
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16/lib
patching script interpreter paths in /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16
checking for references to /build in /nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16...
/nix/store/dwl5nrvi27w14968yv3gbjldvay2iqnl-libmpdclient-2.16
```
