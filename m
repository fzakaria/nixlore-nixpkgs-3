From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 14:53:05 +0000
Message-ID: <46989.c423213589@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423213589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=8083c6d4-ff88-41d4-b345-b7f78b7d05a0)

Attempted: nfs-utils

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92z2bqqg7akgc8mb7biy3z79q0dsg5cm-nfs-utils-2.3.3-lib/lib
patching script interpreter paths in /nix/store/92z2bqqg7akgc8mb7biy3z79q0dsg5cm-nfs-utils-2.3.3-lib
checking for references to /build in /nix/store/92z2bqqg7akgc8mb7biy3z79q0dsg5cm-nfs-utils-2.3.3-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/na4lcw5f19h8vv97h483fjhprbxfvqf5-nfs-utils-2.3.3-man
gzipping man pages under /nix/store/na4lcw5f19h8vv97h483fjhprbxfvqf5-nfs-utils-2.3.3-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/na4lcw5f19h8vv97h483fjhprbxfvqf5-nfs-utils-2.3.3-man
checking for references to /build in /nix/store/na4lcw5f19h8vv97h483fjhprbxfvqf5-nfs-utils-2.3.3-man...
/nix/store/v7z82qr8frsy20253ylfrbfm4hglvmm3-nfs-utils-2.3.3
```
