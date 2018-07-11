From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: get rid of composableDerivation
Date: Wed, 11 Jul 2018 16:41:26 +0000
Message-ID: <43364.c404235314@nixpkgs.nixlore.dev>
In-Reply-To: <43364@nixpkgs.nixlore.dev>
References: <43364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43364#issuecomment-404235314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43364&attempt_id=b04a7ee5-e3f6-4fe1-8bc2-24a4a8a91a57)

Attempted: fltk

Partial log (click to expand)
```
shrinking /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/lib/libfltk.so.1.3
shrinking /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/lib/libfltk_images.so.1.3
shrinking /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/lib/libfltk_forms.so.1.3
gzipping man pages under /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/lib  /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/bin 
patching script interpreter paths in /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4
/nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4/bin/fltk-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-fltk-1.3.4.drv-0 in /nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4...
/nix/store/gz9qml6jlsqaf5g8z8chvrh6k4m6ch8d-fltk-1.3.4
```
