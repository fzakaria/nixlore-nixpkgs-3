From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20180901_a -> 20181001_a
Date: Tue, 02 Oct 2018 10:16:24 +0000
Message-ID: <47657.c426222163@nixpkgs.nixlore.dev>
In-Reply-To: <47657@nixpkgs.nixlore.dev>
References: <47657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47657#issuecomment-426222163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47657&attempt_id=02deb5cd-790b-4dff-b42e-4b6a54f5017e)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec/tasks/gauss_smooth.exe
shrinking /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec/tasks/regression.exe
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec  /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/bin
patching script interpreter paths in /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a
/nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/hndsvrbxd1iwia04yncks8mjiyri2pas-gildas-20181001_a...
```
