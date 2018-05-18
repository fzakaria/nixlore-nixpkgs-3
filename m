From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Fri, 18 May 2018 08:24:24 +0000
Message-ID: <39142.c390133766@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-390133766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39142&attempt_id=bc2b9fef-2858-4f4d-89fb-af1c93249314)

Attempted: networkmanager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/lib  /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/libexec  /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/bin  /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/sbin
patching script interpreter paths in /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6
checking for references to /build in /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6...
moving /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/sbin/* to /nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/1283cnpjmfwa0yg1085bbcn0n65nqwfy-network-manager-1.10.6-dev
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1283cnpjmfwa0yg1085bbcn0n65nqwfy-network-manager-1.10.6-dev/lib
patching script interpreter paths in /nix/store/1283cnpjmfwa0yg1085bbcn0n65nqwfy-network-manager-1.10.6-dev
checking for references to /build in /nix/store/1283cnpjmfwa0yg1085bbcn0n65nqwfy-network-manager-1.10.6-dev...
/nix/store/pmlaavq3szd1wlv5dzkfjb0r5plfjnb0-network-manager-1.10.6
```
