From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.13 -> 1.1.14
Date: Tue, 27 Feb 2018 06:01:57 +0000
Message-ID: <35791.c368757453@nixpkgs.nixlore.dev>
In-Reply-To: <35791@nixpkgs.nixlore.dev>
References: <35791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35791#issuecomment-368757453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35791&attempt_id=eacd3641-b2c1-4d01-875d-61932f601c7b)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ggwr2mc2fa0x3v93q4ab6sza7jk4185s-libmtp-1.1.14-dev/lib 
patching script interpreter paths in /nix/store/ggwr2mc2fa0x3v93q4ab6sza7jk4185s-libmtp-1.1.14-dev
checking for references to /tmp/nix-build-libmtp-1.1.14.drv-0 in /nix/store/ggwr2mc2fa0x3v93q4ab6sza7jk4185s-libmtp-1.1.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/976hj09fvwdfcr789icr2npv66dpw3xq-libmtp-1.1.14
shrinking /nix/store/976hj09fvwdfcr789icr2npv66dpw3xq-libmtp-1.1.14/lib/libmtp.so.9.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/976hj09fvwdfcr789icr2npv66dpw3xq-libmtp-1.1.14/lib 
patching script interpreter paths in /nix/store/976hj09fvwdfcr789icr2npv66dpw3xq-libmtp-1.1.14
checking for references to /tmp/nix-build-libmtp-1.1.14.drv-0 in /nix/store/976hj09fvwdfcr789icr2npv66dpw3xq-libmtp-1.1.14...
/nix/store/iyb3412gsn2bv6zw2bc4yvv2hl85zc0c-libmtp-1.1.14-bin
```
