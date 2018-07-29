From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-top: init at 0.1.0 -> 0.2.0
Date: Sun, 29 Jul 2018 20:36:08 +0000
Message-ID: <44209.c408704123@nixpkgs.nixlore.dev>
In-Reply-To: <44209@nixpkgs.nixlore.dev>
References: <44209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44209#issuecomment-408704123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44209&attempt_id=ddaeeff5-640e-4983-af53-186308f4844f)

Attempted: nix-top

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0/bin
patching script interpreter paths in /nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0
/nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0/bin/.nix-top-wrapped: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0...
/nix/store/z5wkm2ssfm20jpkix764km8d4wv1ql7z-nix-top-0.1.0
```
