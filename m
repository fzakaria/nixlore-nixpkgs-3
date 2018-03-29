From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 5.2.1 -> 6.0.0
Date: Thu, 29 Mar 2018 14:24:06 +0000
Message-ID: <38040.c377251684@nixpkgs.nixlore.dev>
In-Reply-To: <38040@nixpkgs.nixlore.dev>
References: <38040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38040#issuecomment-377251684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38040&attempt_id=45d6821a-a307-414f-8dc8-e461c87c1207)

Attempted: varnish

Partial log (click to expand)
```
/nix/store/l8ghclp3wi8dqd3wdwi16yz071kksvly-varnish-6.0.0/share/varnish/vmodtool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/l8ghclp3wi8dqd3wdwi16yz071kksvly-varnish-6.0.0/share/varnish/vsctool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
moving /nix/store/l8ghclp3wi8dqd3wdwi16yz071kksvly-varnish-6.0.0/sbin/* to /nix/store/l8ghclp3wi8dqd3wdwi16yz071kksvly-varnish-6.0.0/bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqypx1zj0vd7pcfp0pxpm0iq3f9bqs74-varnish-6.0.0-dev/lib
patching script interpreter paths in /nix/store/vqypx1zj0vd7pcfp0pxpm0iq3f9bqs74-varnish-6.0.0-dev
gzipping man pages under /nix/store/b0rd656zmacghmzsxdsl44fja5ji4zsx-varnish-6.0.0-man/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/b0rd656zmacghmzsxdsl44fja5ji4zsx-varnish-6.0.0-man
/nix/store/l8ghclp3wi8dqd3wdwi16yz071kksvly-varnish-6.0.0
```
