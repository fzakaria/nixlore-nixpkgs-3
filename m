From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronometer: 2.1.3 -> 2.2.1
Date: Tue, 27 Feb 2018 05:18:18 +0000
Message-ID: <35747.c368750660@nixpkgs.nixlore.dev>
In-Reply-To: <35747@nixpkgs.nixlore.dev>
References: <35747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35747#issuecomment-368750660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35747&attempt_id=1a5b856d-1364-4966-b158-b6089b7710d0)

Partial log (click to expand)
```
Wrapping program /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1/bin/kronometer
shrinking RPATHs of ELF executables and libraries in /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1
shrinking /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1/bin/.kronometer-wrapped
gzipping man pages under /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1/bin 
patching script interpreter paths in /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1
checking for references to /tmp/nix-build-kronometer-2.2.1.drv-0 in /nix/store/5164lzx4rdrck8h0xap2dx1ml02x8vzv-kronometer-2.2.1...
postPatchMkspecs
postPatchMkspecs
```
