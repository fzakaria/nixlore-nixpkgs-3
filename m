From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] pdns-recursor: 4.1.7 -> 4.1.8 (security)
Date: Tue, 27 Nov 2018 22:19:08 +0000
Message-ID: <51148.c442239583@nixpkgs.nixlore.dev>
In-Reply-To: <51148@nixpkgs.nixlore.dev>
References: <51148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51148#issuecomment-442239583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51148&attempt_id=a4503c01-69f6-4ca5-8743-c1b7d2365e95)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8
shrinking /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/sbin/pdns_recursor
shrinking /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/bin/rec_control
gzipping man pages under /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/bin  /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/sbin
patching script interpreter paths in /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8
checking for references to /build in /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8...
moving /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/sbin/* to /nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8/bin
/nix/store/09wyf3vkxvmmyw4zacy39ch9wjsng722-pdns-recursor-4.1.8
```
