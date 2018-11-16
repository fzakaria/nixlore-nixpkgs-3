From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Fri, 16 Nov 2018 09:03:32 +0000
Message-ID: <48857.c439327233@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439327233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=edb3aa92-0a9b-4e87-85ac-6c49f7fe61cd)

Attempted: perldevelPackages.ClusterSSH

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w0gyc5xkj81ywrchsb0gdiazw4r5knn3-perl5.29.4-X11-Protocol-Other-30/lib
patching script interpreter paths in /nix/store/w0gyc5xkj81ywrchsb0gdiazw4r5knn3-perl5.29.4-X11-Protocol-Other-30
checking for references to /build in /nix/store/w0gyc5xkj81ywrchsb0gdiazw4r5knn3-perl5.29.4-X11-Protocol-Other-30...
shrinking RPATHs of ELF executables and libraries in /nix/store/if38vapx8q8nl685gbynhbjin474l9wp-perl5.29.4-X11-Protocol-Other-30-devdoc
gzipping man pages under /nix/store/if38vapx8q8nl685gbynhbjin474l9wp-perl5.29.4-X11-Protocol-Other-30-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/if38vapx8q8nl685gbynhbjin474l9wp-perl5.29.4-X11-Protocol-Other-30-devdoc
checking for references to /build in /nix/store/if38vapx8q8nl685gbynhbjin474l9wp-perl5.29.4-X11-Protocol-Other-30-devdoc...
cannot build derivation '/nix/store/3q5ccjgvx8l2bksvj5qib54pwjdinbpd-perl5.29.4-App-ClusterSSH-4.13.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3q5ccjgvx8l2bksvj5qib54pwjdinbpd-perl5.29.4-App-ClusterSSH-4.13.2.drv' failed
```
