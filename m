From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: init at 1.3.0
Date: Tue, 13 Feb 2018 10:11:47 +0000
Message-ID: <34921.c365216433@nixpkgs.nixlore.dev>
In-Reply-To: <34921@nixpkgs.nixlore.dev>
References: <34921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34921#issuecomment-365216433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34921&attempt_id=1e289130-99d5-447a-ade2-762331f65130)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0
shrinking /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0/bin/getdns_query
shrinking /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0/lib/libgetdns.so.6.3.0
gzipping man pages under /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0/lib  /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0/bin 
patching script interpreter paths in /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0
checking for references to /tmp/nix-build-getdns-1.3.0.drv-0 in /nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0...
/nix/store/6rjhprzxl4xa69y5z23miih8i8r8h1av-getdns-1.3.0
```
