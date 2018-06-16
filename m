From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libressl
Date: Sat, 16 Jun 2018 00:31:50 +0000
Message-ID: <42081.c397772915@nixpkgs.nixlore.dev>
In-Reply-To: <42081@nixpkgs.nixlore.dev>
References: <42081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42081#issuecomment-397772915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42081&attempt_id=45bc13da-c1fe-4210-a98a-4a6c1d4d03e2)

Attempted: libressl_2_6, libressl_2_7

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zld7xf4hprm9n8vb7axg38ha8ij7mm3i-libressl-2.6.5-man
checking for references to /build in /nix/store/zld7xf4hprm9n8vb7axg38ha8ij7mm3i-libressl-2.6.5-man...
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
Moving /nix/store/f1nwvrsfsy75f59sqjivn2j6ip42xxw2-libressl-2.6.5-bin/bin/nc to /nix/store/95b28zac67yjsf2cva3917smc3qvyrq9-libressl-2.6.5-nc/bin/nc
rmdir: failed to remove '/nix/store/f1nwvrsfsy75f59sqjivn2j6ip42xxw2-libressl-2.6.5-bin/bin': Directory not empty
Moving /nix/store/zld7xf4hprm9n8vb7axg38ha8ij7mm3i-libressl-2.6.5-man/share/man/man1/nc.1.gz to /nix/store/95b28zac67yjsf2cva3917smc3qvyrq9-libressl-2.6.5-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/zld7xf4hprm9n8vb7axg38ha8ij7mm3i-libressl-2.6.5-man/share/man/man1': Directory not empty
/nix/store/f1nwvrsfsy75f59sqjivn2j6ip42xxw2-libressl-2.6.5-bin
/nix/store/89mjr18rszw8lxkw6wv87vzzgvxkvis0-libressl-2.7.4-bin
```
