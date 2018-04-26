From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.0 -> 2018.1
Date: Thu, 26 Apr 2018 19:38:43 +0000
Message-ID: <39560.c384764952@nixpkgs.nixlore.dev>
In-Reply-To: <39560@nixpkgs.nixlore.dev>
References: <39560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39560#issuecomment-384764952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39560&attempt_id=c3a797d1-9b03-471a-9650-f23d5472ec57)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1
shrinking /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1/sbin/batctl
gzipping man pages under /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1/sbin
patching script interpreter paths in /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1
checking for references to /build in /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1...
moving /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1/sbin/* to /nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1/bin
/nix/store/8djn6psqrxjc66chnig215c5z8il9zaw-batctl-2018.1
```
