From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization-gui: 3.1.24 -> 3.1.25
Date: Wed, 28 Feb 2018 18:35:38 +0000
Message-ID: <36102.c369337756@nixpkgs.nixlore.dev>
In-Reply-To: <36102@nixpkgs.nixlore.dev>
References: <36102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36102#issuecomment-369337756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36102&attempt_id=74742b69-3204-4477-9935-d02436e688ec)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25
shrinking /nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25/bin/yubikey-personalization-gui
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25/bin
patching script interpreter paths in /nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25
checking for references to /build in /nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25...
/nix/store/cka204d8qjr878fhyfkn83kx1hhc2z92-yubikey-personalization-gui-3.1.25
```
