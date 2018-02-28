From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.7 -> 2.7.12
Date: Wed, 28 Feb 2018 04:08:44 +0000
Message-ID: <36016.c369115283@nixpkgs.nixlore.dev>
In-Reply-To: <36016@nixpkgs.nixlore.dev>
References: <36016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36016#issuecomment-369115283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36016&attempt_id=83316f49-7cf2-493f-921b-344fa1e6178c)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12
gzipping man pages under /nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12/bin 
patching script interpreter paths in /nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12
/nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
checking for references to /tmp/nix-build-sec-2.7.12.drv-0 in /nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12...
/nix/store/586lmj690hk6bvlsbzmx44kfcpamxs1l-sec-2.7.12
```
