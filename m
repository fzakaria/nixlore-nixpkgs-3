From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 01:12:54 +0000
Message-ID: <37824.c376020062@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376020062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=c992a8fd-fb05-4d43-be82-219931c9b4aa)

Attempted: libusb1

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5wk75f6zd7ha7vhm4y3pd9p1qbc3vmgd-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/5wk75f6zd7ha7vhm4y3pd9p1qbc3vmgd-libusb-1.0.22
checking for references to /build in /nix/store/5wk75f6zd7ha7vhm4y3pd9p1qbc3vmgd-libusb-1.0.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/1pnhnr6hjvd97928ygnmcgv2mck9ci5c-libusb-1.0.22-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
/nix/store/5wk75f6zd7ha7vhm4y3pd9p1qbc3vmgd-libusb-1.0.22
stripping (with command strip and flags -S) in /nix/store/1pnhnr6hjvd97928ygnmcgv2mck9ci5c-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/1pnhnr6hjvd97928ygnmcgv2mck9ci5c-libusb-1.0.22-dev
checking for references to /build in /nix/store/1pnhnr6hjvd97928ygnmcgv2mck9ci5c-libusb-1.0.22-dev...
```
