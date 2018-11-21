From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easysnap: 2018-10-28 -> 2018-11-20
Date: Wed, 21 Nov 2018 09:29:16 +0000
Message-ID: <50830.c440595402@nixpkgs.nixlore.dev>
In-Reply-To: <50830@nixpkgs.nixlore.dev>
References: <50830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50830#issuecomment-440595402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50830&attempt_id=25a22e81-59af-4d3b-8b48-d8aa470b5584)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20/bin
patching script interpreter paths in /nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20
/nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20...
/nix/store/hnc9k9pd8rg28mfn4j4569hba69fbd88-easysnap-unstable-2018-11-20
```
