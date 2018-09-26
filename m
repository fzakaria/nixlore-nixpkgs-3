From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neap: init at 0.7.2
Date: Wed, 26 Sep 2018 15:44:55 +0000
Message-ID: <47393.c424765345@nixpkgs.nixlore.dev>
In-Reply-To: <47393@nixpkgs.nixlore.dev>
References: <47393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47393#issuecomment-424765345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47393&attempt_id=bbfa112b-412a-4c66-a1b9-63dae2031836)

Attempted: neap

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2
gzipping man pages under /nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2/bin
patching script interpreter paths in /nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2
/nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2/bin/neap: interpreter directive changed from "/usr/bin/python2" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2...
wrapping `/nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2/bin/neap'...
/nix/store/acay3c80jsfl7rgmlhz5xfdigk8ffvax-neap-0.7.2
```
