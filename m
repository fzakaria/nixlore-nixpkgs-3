From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: 1.0 -> 1.1
Date: Thu, 20 Sep 2018 19:07:40 +0000
Message-ID: <47036.c423298240@nixpkgs.nixlore.dev>
In-Reply-To: <47036@nixpkgs.nixlore.dev>
References: <47036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47036#issuecomment-423298240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47036&attempt_id=03fb7096-9aaf-4075-872c-fb314af830f4)

Attempted: ioping

Partial log (click to expand)
```
install -m 644 ioping.1 /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1
shrinking /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1/bin/ioping
gzipping man pages under /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1/bin
patching script interpreter paths in /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1
checking for references to /build in /nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1...
/nix/store/pwjpkhcp5p5nx9ag33r9vhzdb0fn3vg0-ioping-1.1
```
