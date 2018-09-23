From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xloadimage: init at 4.1
Date: Sun, 23 Sep 2018 07:29:47 +0000
Message-ID: <47198.c423797555@nixpkgs.nixlore.dev>
In-Reply-To: <47198@nixpkgs.nixlore.dev>
References: <47198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47198#issuecomment-423797555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47198&attempt_id=18f8a9f1-6368-4b23-80cb-b112a0fe44fd)

Attempted: xloadimage

Partial log (click to expand)
```
'/nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1/share/man/man1/xsetbg.1x' -> '/nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1/share/man/man1/xloadimage.1x'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1
shrinking /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1/bin/xloadimage
gzipping man pages under /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1/bin
patching script interpreter paths in /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1
checking for references to /build in /nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1...
/nix/store/jj2p9rh5yg148xvdnq2izv8f3qpp88x5-xloadimage-4.1
```
