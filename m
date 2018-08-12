From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 16 -> 17
Date: Sun, 12 Aug 2018 08:02:15 +0000
Message-ID: <44927.c412325927@nixpkgs.nixlore.dev>
In-Reply-To: <44927@nixpkgs.nixlore.dev>
References: <44927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44927#issuecomment-412325927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44927&attempt_id=ab14cbf2-4c42-4a5c-b1c5-362709b14679)

Attempted: efibootmgr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17
shrinking /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/sbin/efibootdump
shrinking /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/sbin/efibootmgr
gzipping man pages under /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/sbin
patching script interpreter paths in /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17
checking for references to /build in /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17...
moving /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/sbin/* to /nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17/bin
/nix/store/c9jq2nbwkiqkhmnx01qn9vgb4qkcgh27-efibootmgr-17
```
