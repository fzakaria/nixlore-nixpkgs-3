From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Tue, 07 Aug 2018 10:06:15 +0000
Message-ID: <39142.c411005209@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-411005209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39142&attempt_id=bed17721-9c3a-44f4-9ed6-92163e14f5bb)

Attempted: networkmanager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/lib  /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/libexec  /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/bin  /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/sbin
patching script interpreter paths in /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2
checking for references to /build in /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2...
moving /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/sbin/* to /nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/mwlkr8gxngi1a2l9kckgh9zads3629iv-network-manager-1.12.2-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwlkr8gxngi1a2l9kckgh9zads3629iv-network-manager-1.12.2-dev/lib
patching script interpreter paths in /nix/store/mwlkr8gxngi1a2l9kckgh9zads3629iv-network-manager-1.12.2-dev
checking for references to /build in /nix/store/mwlkr8gxngi1a2l9kckgh9zads3629iv-network-manager-1.12.2-dev...
/nix/store/w1gma7i2pybsc16v36cqgxhly7bzfyf6-network-manager-1.12.2
```
