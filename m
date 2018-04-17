From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dante improvements
Date: Tue, 17 Apr 2018 13:47:46 +0000
Message-ID: <39005.c381998677@nixpkgs.nixlore.dev>
In-Reply-To: <39005@nixpkgs.nixlore.dev>
References: <39005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39005#issuecomment-381998677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39005&attempt_id=dc4fdaae-db9e-49c4-b4b4-a2e8ed1daba3)

Attempted: dante

Partial log (click to expand)
```
shrinking /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/lib/libdsocks.so
shrinking /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/lib/libsocks.so.0.1.1
gzipping man pages under /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/lib  /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/bin  /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/sbin
patching script interpreter paths in /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2
/nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/bin/socksify: interpreter directive changed from "/bin/sh -" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -"
checking for references to /build in /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2...
moving /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/sbin/* to /nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2/bin
/nix/store/frj79lydajw4ivqc9adf781688mky754-dante-1.4.2
```
