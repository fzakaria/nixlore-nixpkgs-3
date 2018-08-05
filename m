From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: make mailutils overridable
Date: Sun, 05 Aug 2018 19:51:51 +0000
Message-ID: <44504.c410543529@nixpkgs.nixlore.dev>
In-Reply-To: <44504@nixpkgs.nixlore.dev>
References: <44504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44504#issuecomment-410543529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44504&attempt_id=0c3fcabb-5e70-450f-8f4d-078496f012fc)

Attempted: logrotate

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0
shrinking /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0/sbin/logrotate
gzipping man pages under /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0/sbin 
patching script interpreter paths in /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0
checking for references to /tmp/nix-build-logrotate-3.14.0.drv-0 in /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0...
moving /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0/sbin/* to /nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0/bin
/nix/store/j8syawq62vyn38kd2pzjpc64br5j35k0-logrotate-3.14.0
```
