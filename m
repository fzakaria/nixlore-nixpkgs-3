From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Sun, 04 Nov 2018 00:26:15 +0000
Message-ID: <36948.c435631758@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-435631758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=dc180fe1-5d11-43f4-9328-72993f33903b)

Attempted: glibc

Partial log (click to expand)
```
checking for references to /build in /nix/store/wsa5nkdf644ryv9p8zpn2d2qwsva9dff-glibc-2.27-bin...
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/wsa5nkdf644ryv9p8zpn2d2qwsva9dff-glibc-2.27-bin/sbin/* to /nix/store/wsa5nkdf644ryv9p8zpn2d2qwsva9dff-glibc-2.27-bin/bin
checking for references to /build in /nix/store/5ds0vi1w2fki4v061ppm5xp225dgyw7j-glibc-2.27-dev...
could not find build ID of /nix/store/0a1hhqqcvp4akjd1s20wq3qx298ld4in-glibc-2.27-static/lib/libmcheck.a, skipping
checking for references to /build in /nix/store/0a1hhqqcvp4akjd1s20wq3qx298ld4in-glibc-2.27-static...
wrong ELF type
checking for references to /build in /nix/store/8w2dkwgjd22xbqlmvyjpd1rvwm77yrar-glibc-2.27-debug...
/nix/store/4y1w2p3c5m0gh9xphfir1zfw09jan57f-glibc-2.27
```
