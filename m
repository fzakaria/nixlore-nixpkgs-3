From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: 0.6.1 -> 0.7.0
Date: Fri, 26 Oct 2018 17:10:49 +0000
Message-ID: <49135.c433478744@nixpkgs.nixlore.dev>
In-Reply-To: <49135@nixpkgs.nixlore.dev>
References: <49135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49135#issuecomment-433478744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49135&attempt_id=435fd75d-b9bd-4a91-8d73-f10d817fef12)

Attempted: soapysdr-with-plugins

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0
shrinking /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/bin/SoapySDRUtil
shrinking /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/lib/python3.6/site-packages/_SoapySDR.so
shrinking /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/lib/libSoapySDR.so.0.7.0
gzipping man pages under /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/lib  /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0/bin
patching script interpreter paths in /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0
checking for references to /build in /nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0...
/nix/store/ds2rbphazhmng8xn06f9apdjid71ikwz-soapysdr-0.7.0
```
