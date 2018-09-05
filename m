From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 19:00:54 +0000
Message-ID: <46075.c418844236@nixpkgs.nixlore.dev>
In-Reply-To: <46075@nixpkgs.nixlore.dev>
References: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075#issuecomment-418844236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46075&attempt_id=ab82c416-79a2-4cdf-8efa-e4157d2c4979)

Attempted: texinfo, texinfoInteractive

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/lib  /nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/bin
patching script interpreter paths in /nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5
/nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/bin/pdftexi2dvi: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/bin/texi2pdf: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/bin/texi2dvi: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5/bin/texindex: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5...
/nix/store/1yzj6v7nbs2c2xjnd49jmm7my0bfjqwv-texinfo-6.5
/nix/store/92901x6a118nasi1rrnaqg839x3bvyrr-texinfo-interactive-6.5
```
