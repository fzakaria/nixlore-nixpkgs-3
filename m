From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 01:58:30 +0000
Message-ID: <42324.c399297111@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399297111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=074ff542-ef6a-4dac-b6fa-16e8cff59b6d)

Attempted: libblockdev, libselinux, libsepol, lvm2, ntfs3g, parted, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/vpw241wr2vqw8i1wcnh9vbfm5ir817nd-udisks-2.7.6-devdoc...
/nix/store/fqh3bmhzcji8h1b2vcbyw75l8rsi2d26-libblockdev-2.18
/nix/store/kiw81q3sgb9any3da0zzmg411xc3945j-libselinux-2.7-bin
/nix/store/jhz5wla94wmk4blwzfgxjdpv0fq3ihbj-libsepol-2.7-bin
/nix/store/jn3xsgzwrvjdkr794zxqgmxsm20ilr8b-lvm2-2.02.177
/nix/store/sigih1bq1mjcf0mmg45xyk74drabya8a-ntfs3g-2017.3.23
/nix/store/1hvcs32yrp1fkf7w6f3cgm2jq89angib-parted-3.2
/nix/store/fzqsm1d7hv8c31chyy3cy7qbgpxwjvjf-pcsclite-1.8.23-bin
/nix/store/jisykra5k8r61m8n7b785cas67d837gq-udisks-2.7.6
/nix/store/qcw410x37v90vpj3jb8va24lq694p2wd-volume_key-0.3.10
```
