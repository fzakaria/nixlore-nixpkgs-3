From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrtg: 2.17.4 -> 2.17.7
Date: Wed, 18 Jul 2018 17:37:47 +0000
Message-ID: <43750.c406014195@nixpkgs.nixlore.dev>
In-Reply-To: <43750@nixpkgs.nixlore.dev>
References: <43750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43750#issuecomment-406014195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43750&attempt_id=feca0e88-792c-4e09-8163-bff9ab1b5ba5)

Attempted: mrtg

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7
shrinking /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7/bin/rateup
gzipping man pages under /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7/lib  /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7/bin
patching script interpreter paths in /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7
/nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7/bin/mrtg-traffic-sum: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/7dn8rrvjmigv13wgzlmgdg2l4m6q6bwx-perl-5.24.4/bin/perl -w"
checking for references to /build in /nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7...
/nix/store/xqs7fi5ddp4kjki502qbxkm6cdqd5np1-mrtg-2.17.7
```
