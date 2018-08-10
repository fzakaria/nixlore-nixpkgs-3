From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 23:13:47 +0000
Message-ID: <44840.c412229368@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412229368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=1d31a7e4-8769-47d5-85bf-1c66e276d06d)

Attempted: mruby

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1
shrinking /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/bin/mrbc
shrinking /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/bin/mirb
shrinking /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/bin/mruby-strip
shrinking /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/bin/mruby
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/lib  /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1/bin
patching script interpreter paths in /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1
checking for references to /build in /nix/store/hni7930a3lm6n0kwwys8s6ixls4jcpiz-mruby-1.4.1...
```
