From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 13:32:53 +0000
Message-ID: <45432.c416227885@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416227885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=41d579b8-e8e9-411c-90e9-44e4452841a4)

Attempted: texlive.bin.core

Partial log (click to expand)
```
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018/bin/mktextfm: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018/bin/mktexpk: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018/bin/mktexmf: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018/bin/mktexlsr: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/gsrkkgxlvwqm1whmnpv7gc5hi59nx60i-texlive-bin-2018-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gsrkkgxlvwqm1whmnpv7gc5hi59nx60i-texlive-bin-2018-doc
checking for references to /build in /nix/store/gsrkkgxlvwqm1whmnpv7gc5hi59nx60i-texlive-bin-2018-doc...
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018
```
