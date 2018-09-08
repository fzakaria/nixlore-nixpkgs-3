From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sat, 08 Sep 2018 22:23:31 +0000
Message-ID: <46401.c419676694@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-419676694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46401&attempt_id=84fffe64-ff77-485a-9bd5-8bd8dddbb67b)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5
shrinking /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/bin/rpcinfo
shrinking /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/sbin/rpcbind
gzipping man pages under /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/bin  /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5
checking for references to /build in /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5...
moving /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/sbin/* to /nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5/bin
/nix/store/wl45ainzhq8awxdbps4rn9kznnhz3s66-rpcbind-1.2.5
```
