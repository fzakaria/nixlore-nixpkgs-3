From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 29 Aug 2018 09:49:24 +0000
Message-ID: <45432.c416894213@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416894213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=fea1fb5f-9c65-4218-9dd6-74ed03da3d47)

Attempted: texlive.bin.core

Partial log (click to expand)
```
/nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018/bin/mktextfm: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018/bin/mktexpk: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018/bin/mktexmf: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018/bin/mktexlsr: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/s15sbk251wc2ihvw9phgywc79z7zmhdn-texlive-bin-2018-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s15sbk251wc2ihvw9phgywc79z7zmhdn-texlive-bin-2018-doc
checking for references to /build in /nix/store/s15sbk251wc2ihvw9phgywc79z7zmhdn-texlive-bin-2018-doc...
/nix/store/82f634c37hpbykbpyd1vvaqqdc06sj9g-texlive-bin-2018
```
