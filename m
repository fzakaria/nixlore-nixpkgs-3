From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] cloc: 1.76 -> 1.78
Date: Mon, 10 Sep 2018 19:52:21 +0000
Message-ID: <46494.c420038454@nixpkgs.nixlore.dev>
In-Reply-To: <46494@nixpkgs.nixlore.dev>
References: <46494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46494#issuecomment-420038454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46494&attempt_id=2bd86cab-3a2a-4e91-b0b5-1d9654dd61dc)

Attempted: cloc

Partial log (click to expand)
```
install -m 644 *.1 /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78
gzipping man pages under /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78/bin
patching script interpreter paths in /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78
/nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78/bin/cloc: interpreter directive changed from "/usr/local/perl/5.28.0/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78...
/nix/store/k59lcsv3n1lk7wsy5zsdic20jn4dsi0x-cloc-1.78
```
