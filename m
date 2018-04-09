From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: fix SSH filter script; clean up build inputs
Date: Mon, 09 Apr 2018 21:13:35 +0000
Message-ID: <38660.c379895973@nixpkgs.nixlore.dev>
In-Reply-To: <38660@nixpkgs.nixlore.dev>
References: <38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38660#issuecomment-379895973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38660&attempt_id=79421d31-1c6f-4292-9cdb-016e8c72fc8c)

Attempted: btrbk

Partial log (click to expand)
```
build flags: SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash
generating manpages...
make[1]: Entering directory '/build/btrbk-0.26.1/doc'
a2x -L -d manpage -f manpage btrbk.1.asciidoc
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/4xy6hsvfb26v6nh87d0s3qd4q91hv3ns-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/build/btrbk-0.26.1/doc/btrbk.1.xml" returned non-zero exit status 5
make[1]: *** [Makefile:46: btrbk.1] Error 1
make[1]: Leaving directory '/build/btrbk-0.26.1/doc'
make: *** [Makefile:76: man] Error 2
builder for '/nix/store/ra7jpjw8ddxy7kw4qqvyzw5apzx9i0d8-btrbk-0.26.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ra7jpjw8ddxy7kw4qqvyzw5apzx9i0d8-btrbk-0.26.1.drv' failed
```
