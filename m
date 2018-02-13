From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: init at 1.3.0
Date: Tue, 13 Feb 2018 10:13:06 +0000
Message-ID: <34921.c365216813@nixpkgs.nixlore.dev>
In-Reply-To: <34921@nixpkgs.nixlore.dev>
References: <34921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34921#issuecomment-365216813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34921&attempt_id=d5a4c73e-5095-42a2-b3bf-6611c72977f4)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0
shrinking /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0/bin/getdns_query
shrinking /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0/lib/libgetdns.so.6.3.0
gzipping man pages under /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0/lib  /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0/bin
patching script interpreter paths in /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0
checking for references to /build in /nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0...
/nix/store/cc06057ic7ak8q6ja741pqa3ckgsa9md-getdns-1.3.0
```
