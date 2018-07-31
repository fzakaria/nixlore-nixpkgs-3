From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.4 -> 0.5
Date: Tue, 31 Jul 2018 21:18:00 +0000
Message-ID: <44273.c409371091@nixpkgs.nixlore.dev>
In-Reply-To: <44273@nixpkgs.nixlore.dev>
References: <44273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44273#issuecomment-409371091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44273&attempt_id=4972900a-c248-412c-a0e5-1ea978eca5b2)

Attempted: memo

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/zfqq721bmqzdrhm0fcx2jxp45mym9rvr-memo-0.5/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfqq721bmqzdrhm0fcx2jxp45mym9rvr-memo-0.5/bin
patching script interpreter paths in /nix/store/zfqq721bmqzdrhm0fcx2jxp45mym9rvr-memo-0.5
/nix/store/zfqq721bmqzdrhm0fcx2jxp45mym9rvr-memo-0.5/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/zfqq721bmqzdrhm0fcx2jxp45mym9rvr-memo-0.5
```
