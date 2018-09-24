From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.6.0 -> 0.6.1
Date: Mon, 24 Sep 2018 18:27:38 +0000
Message-ID: <47286.c424076801@nixpkgs.nixlore.dev>
In-Reply-To: <47286@nixpkgs.nixlore.dev>
References: <47286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47286#issuecomment-424076801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47286&attempt_id=ac7c87d3-cd3b-47bd-ba8a-aa7c22509237)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/libexec/c-lightning/lightning_closingd
shrinking /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/libexec/c-lightning/lightning_channeld
shrinking /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/bin/lightningd
shrinking /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/bin/lightning-cli
gzipping man pages under /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/libexec  /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1/bin
patching script interpreter paths in /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1
checking for references to /build in /nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1...
/nix/store/c7z1qm8bzxpji8jziipvc4fpyjl6z9qr-clightning-0.6.1
```
