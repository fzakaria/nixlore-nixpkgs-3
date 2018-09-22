From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: init at 0.3.0
Date: Sat, 22 Sep 2018 23:12:07 +0000
Message-ID: <47195.c423779849@nixpkgs.nixlore.dev>
In-Reply-To: <47195@nixpkgs.nixlore.dev>
References: <47195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47195#issuecomment-423779849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47195&attempt_id=810c33c0-b64a-4169-a43b-1cd0466c1ed2)

Attempted: desync

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin
shrinking /nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin/bin/desync
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin/bin
patching script interpreter paths in /nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin
checking for references to /build in /nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/4lv98sjhcqz0dx7xnb8h84gzsky0abs1-desync-0.3.0-bin
```
