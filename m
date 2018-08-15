From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Wed, 15 Aug 2018 22:33:16 +0000
Message-ID: <45091.c413360031@nixpkgs.nixlore.dev>
In-Reply-To: <45091@nixpkgs.nixlore.dev>
References: <45091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45091#issuecomment-413360031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45091&attempt_id=3bf245f6-ac9e-4497-8e81-683085f4c6e4)

Attempted: samba

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/am5pgwxd6cy3l6kf5ypq6yv0329sgz67-samba-4.7.9-dev/lib
patching script interpreter paths in /nix/store/am5pgwxd6cy3l6kf5ypq6yv0329sgz67-samba-4.7.9-dev
checking for references to /build in /nix/store/am5pgwxd6cy3l6kf5ypq6yv0329sgz67-samba-4.7.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gd74ckgfvpsjlccdhm5id0qx7i6qqf4f-samba-4.7.9-man
gzipping man pages under /nix/store/gd74ckgfvpsjlccdhm5id0qx7i6qqf4f-samba-4.7.9-man/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gd74ckgfvpsjlccdhm5id0qx7i6qqf4f-samba-4.7.9-man
checking for references to /build in /nix/store/gd74ckgfvpsjlccdhm5id0qx7i6qqf4f-samba-4.7.9-man...
/nix/store/54937n3s2b9xpgakyg7c7a49i4njydvy-samba-4.7.9
```
