From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with sh: jupyter: command not found
Date: Sun, 01 Sep 2019 13:47:05 +0000
Message-ID: <42904.c526920580@nixpkgs.nixlore.dev>
In-Reply-To: <42904@nixpkgs.nixlore.dev>
References: <42904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42904#issuecomment-526920580
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ubunut the script from the wiki fails with a different message so I don't think this problem is a macos problem.
```
** R
** data
** inst
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (xts)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vl6j6g868lgmslsvlylhlirs6h6msfw-r-xts-0.11-2
shrinking /nix/store/4vl6j6g868lgmslsvlylhlirs6h6msfw-r-xts-0.11-2/library/xts/libs/xts.so
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/4vl6j6g868lgmslsvlylhlirs6h6msfw-r-xts-0.11-2
checking for references to /build/ in /nix/store/4vl6j6g868lgmslsvlylhlirs6h6msfw-r-xts-0.11-2...
building '/nix/store/21qs6jxvxl22vv2m8a5wa78szc2pcckp-R-3.5.2-wrapper.drv'...
building '/nix/store/dwhq2l81la76rbli0ymyyy88kn1s9353-jupyter-R-kernel.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Error in system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE) : 
  error in running command
Calls: <Anonymous> ... regexpr -> defaultKernelName -> <Anonymous> -> Sys.which
Execution halted
builder for '/nix/store/dwhq2l81la76rbli0ymyyy88kn1s9353-jupyter-R-kernel.drv' failed with exit code 1
error: build of '/nix/store/dwhq2l81la76rbli0ymyyy88kn1s9353-jupyter-R-kernel.drv' failed
```
