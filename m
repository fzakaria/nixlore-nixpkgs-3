From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Sat, 07 Jul 2018 13:08:38 +0000
Message-ID: <42324.c403214582@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-403214582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=c7f33900-cd97-4ba2-ba52-6f16730e1bec)

Attempted: lvm2, ntfs3g, udisksMinimal

Partial log (click to expand)
```
checking for references to /build in /nix/store/zl44p72hz3hj8i34w9cn9w0wqhb2497a-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/sa9j1zdd5plmya7dsq3flrjv2663a0fw-udisks-2.7.6-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sa9j1zdd5plmya7dsq3flrjv2663a0fw-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/sa9j1zdd5plmya7dsq3flrjv2663a0fw-udisks-2.7.6-dev
checking for references to /build in /nix/store/sa9j1zdd5plmya7dsq3flrjv2663a0fw-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/jhmkqvkizd4b214nx04d7kjh6qy3r626-udisks-2.7.6-devdoc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jhmkqvkizd4b214nx04d7kjh6qy3r626-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/jhmkqvkizd4b214nx04d7kjh6qy3r626-udisks-2.7.6-devdoc...
```
