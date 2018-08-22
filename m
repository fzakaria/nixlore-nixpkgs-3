From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numactl: 2.0.11 -> 2.0.12
Date: Wed, 22 Aug 2018 18:10:07 +0000
Message-ID: <45461.c415126737@nixpkgs.nixlore.dev>
In-Reply-To: <45461@nixpkgs.nixlore.dev>
References: <45461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45461#issuecomment-415126737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45461&attempt_id=83f49bb6-bb5f-4ca6-8a17-7f3001b1d551)

Attempted: numactl

Partial log (click to expand)
```
shrinking /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/bin/migratepages
shrinking /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/bin/memhog
shrinking /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/bin/numademo
shrinking /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/bin/numastat
gzipping man pages under /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/lib  /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12/bin
patching script interpreter paths in /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12
checking for references to /build in /nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12...
/nix/store/rg9q34s33qpxf46qjkjf30qcczbjnypn-numactl-2.0.12
```
