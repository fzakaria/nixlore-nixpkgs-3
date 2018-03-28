From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.4 -> 1.8.5
Date: Wed, 28 Mar 2018 13:35:22 +0000
Message-ID: <37998.c376888734@nixpkgs.nixlore.dev>
In-Reply-To: <37998@nixpkgs.nixlore.dev>
References: <37998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37998#issuecomment-376888734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37998&attempt_id=86153a4b-ba3c-4a9e-987e-be64f9d26044)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/doc to /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5
shrinking /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/sbin/haproxy
gzipping man pages under /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/sbin
patching script interpreter paths in /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5
checking for references to /tmp/nix-build-haproxy-1.8.5.drv-0 in /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5...
moving /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/sbin/* to /nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5/bin
/nix/store/c14q8259sly16i5m3bqw0xgd7n1id45p-haproxy-1.8.5
```
