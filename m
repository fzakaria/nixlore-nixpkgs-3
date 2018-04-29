From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Sun, 29 Apr 2018 22:02:29 +0000
Message-ID: <37814.c385285396@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385285396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=733c826f-0bf5-4382-a351-3fe253e6ca1e)

Attempted: systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vyb3ka9bks2nzraibmvx9kwl3bcx2nhc-systemd-238-man
gzipping man pages under /nix/store/vyb3ka9bks2nzraibmvx9kwl3bcx2nhc-systemd-238-man/share/man/
strip is /nix/store/fzj1a9khx6wwp3zlf8lkf6kv17x1g5gb-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vyb3ka9bks2nzraibmvx9kwl3bcx2nhc-systemd-238-man
checking for references to /build in /nix/store/vyb3ka9bks2nzraibmvx9kwl3bcx2nhc-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vmfsv7hzvn3nchh2pibchki9sidd00xg-systemd-238-dev
strip is /nix/store/fzj1a9khx6wwp3zlf8lkf6kv17x1g5gb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmfsv7hzvn3nchh2pibchki9sidd00xg-systemd-238-dev/lib
patching script interpreter paths in /nix/store/vmfsv7hzvn3nchh2pibchki9sidd00xg-systemd-238-dev
checking for references to /build in /nix/store/vmfsv7hzvn3nchh2pibchki9sidd00xg-systemd-238-dev...
```
