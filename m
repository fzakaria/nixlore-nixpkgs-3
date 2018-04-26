From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Thu, 26 Apr 2018 11:07:04 +0000
Message-ID: <39142.c384600799@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-384600799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39142&attempt_id=7a3e1954-3928-40f6-9a1a-a0039e29f376)

Attempted: networkmanager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/lib  /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/libexec  /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/bin  /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/sbin
patching script interpreter paths in /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6
checking for references to /build in /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6...
moving /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/sbin/* to /nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/12jziqi8k6frjkk11mqwnyih82pqaw8f-network-manager-1.10.6-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12jziqi8k6frjkk11mqwnyih82pqaw8f-network-manager-1.10.6-dev/lib
patching script interpreter paths in /nix/store/12jziqi8k6frjkk11mqwnyih82pqaw8f-network-manager-1.10.6-dev
checking for references to /build in /nix/store/12jziqi8k6frjkk11mqwnyih82pqaw8f-network-manager-1.10.6-dev...
/nix/store/6r4bc1vszsl3hykx8fj9y9ip2wbnkcbm-network-manager-1.10.6
```
