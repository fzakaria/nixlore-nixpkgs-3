From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Sat, 15 Sep 2018 21:18:50 +0000
Message-ID: <46668.c421636434@nixpkgs.nixlore.dev>
In-Reply-To: <46668@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#issuecomment-421636434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46668&attempt_id=e59a904b-e53e-4381-a6a2-6f06176219e4)

Attempted: doitlive, python27Packages.click-completion, python27Packages.click-didyoumean, python27Packages.shellingham, python36Packages.click-completion, python36Packages.click-didyoumean, python36Packages.shellingham

Partial log (click to expand)
```
Successfully installed doitlive-4.0.1
/build/doitlive-4.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1/lib  /nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1/bin
patching script interpreter paths in /nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1
checking for references to /build in /nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1...
wrapping `/nix/store/9qv8l0chx1zli7jxnbhsdvmj15aj7f9w-doitlive-4.0.1/bin/doitlive'...
error: build of '/nix/store/4cp69qf58qm9zad6gbf7n7y4x2wrz9s6-python2.7-click-completion-0.4.1.drv' failed
```
