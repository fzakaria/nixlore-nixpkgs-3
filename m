From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.11 -> 1.5.12
Date: Fri, 09 Nov 2018 18:59:08 +0000
Message-ID: <50050.c437460491@nixpkgs.nixlore.dev>
In-Reply-To: <50050@nixpkgs.nixlore.dev>
References: <50050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50050#issuecomment-437460491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50050&attempt_id=ce2298c6-a092-45ec-9f3b-a19e7f43f8ea)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.12'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12
shrinking /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12/bin/memcached
gzipping man pages under /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12/bin
patching script interpreter paths in /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12
checking for references to /build in /nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12...
/nix/store/i1pg0y0j1zvhwbs1h3gj0sis4djdcicj-memcached-1.5.12
```
