From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 15:42:52 +0000
Message-ID: <46319.c419480633@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419480633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=94aa100c-db55-4148-a83f-083f6da356c4)

Attempted: maxima

Partial log (click to expand)
```
gzipping man pages under /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/lib  /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/libexec  /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0
/nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0...
/nix/store/k5yiwy01s9jzzlqr4c114v4pxfls8fwn-maxima-5.41.0
```
