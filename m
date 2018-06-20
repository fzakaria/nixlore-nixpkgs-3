From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Wed, 20 Jun 2018 19:18:10 +0000
Message-ID: <42150.c398865500@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-398865500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=31f65f15-b8c1-4c07-9493-e4bf8d795715)

Attempted: libgcrypt

Partial log (click to expand)
```
gzipping man pages under /nix/store/p7c33xvnpf83f3m6m8dza0rcf027gb03-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7c33xvnpf83f3m6m8dza0rcf027gb03-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/p7c33xvnpf83f3m6m8dza0rcf027gb03-libgcrypt-1.8.3-dev
/nix/store/p7c33xvnpf83f3m6m8dza0rcf027gb03-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p7c33xvnpf83f3m6m8dza0rcf027gb03-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qhc2zxbnln2f1hdh5sri9pdd86xicsdw-libgcrypt-1.8.3-info
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qhc2zxbnln2f1hdh5sri9pdd86xicsdw-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/qhc2zxbnln2f1hdh5sri9pdd86xicsdw-libgcrypt-1.8.3-info...
```
