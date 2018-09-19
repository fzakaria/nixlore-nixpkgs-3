From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Wed, 19 Sep 2018 03:11:16 +0000
Message-ID: <46753.c422634913@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-422634913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=ee0d8bdf-43e3-4a70-bbf1-4a68855035d6)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26
shrinking /nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26/bin/openspin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26
checking for references to /build in /nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26...
/nix/store/nzck1qm0fidiwbsbgn886p9kry9sgl3i-openspin-unstable-2018-02-26
```
