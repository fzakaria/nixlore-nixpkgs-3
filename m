From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway module: make it useful to end user
Date: Wed, 25 Oct 2017 18:28:49 +0000
Message-ID: <30800.r71965342@nixpkgs.nixlore.dev>
In-Reply-To: <30800@nixpkgs.nixlore.dev>
References: <30800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30800#pullrequestreview-71965342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
build flags: -j1 -l1 SHELL=/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash
Scanning dependencies of target man-swaylock.1
[  1%] swaylock.1
a2x: WARNING: --destination-dir option is only applicable to HTML based outputs
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/nlp6x6w8ypx829yrj48qxxkvv5zl3g8a-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/tmp/nix-build-sway-0.14.0.drv-0/sway-0.14.0-src/build/bin/swaylock.1.xml" returned non-zero exit status 5
make[2]: *** [swaylock/CMakeFiles/man-swaylock.1.dir/build.make:61: bin/swaylock.1] Error 1
make[1]: *** [CMakeFiles/Makefile2:915: swaylock/CMakeFiles/man-swaylock.1.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/s4c566rw5ndfyf32pnbfxx3kvz7m4hyv-sway-0.14.0.drv’ failed with exit code 2
error: build of ‘/nix/store/s4c566rw5ndfyf32pnbfxx3kvz7m4hyv-sway-0.14.0.drv’ failed
```
