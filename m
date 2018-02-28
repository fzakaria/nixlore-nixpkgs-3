From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nq: 0.1 -> 0.2.2
Date: Wed, 28 Feb 2018 07:53:44 +0000
Message-ID: <35924.c369151160@nixpkgs.nixlore.dev>
In-Reply-To: <35924@nixpkgs.nixlore.dev>
References: <35924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35924#issuecomment-369151160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35924&attempt_id=d3503521-93d2-4162-899c-1383a6c2ff42)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2
shrinking /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2/bin/fq
shrinking /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2/bin/nq
gzipping man pages under /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2/bin
patching script interpreter paths in /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2
/nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2/bin/tq: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2...
/nix/store/bxlddlz55h9b949ifar5v1y8mhd7lyr9-nq-0.2.2
```
