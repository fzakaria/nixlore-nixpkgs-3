From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: musl patch
Date: Mon, 26 Mar 2018 00:01:39 +0000
Message-ID: <37816.c376014447@nixpkgs.nixlore.dev>
In-Reply-To: <37816@nixpkgs.nixlore.dev>
References: <37816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37816#issuecomment-376014447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37816&attempt_id=d6acfed4-9ec4-47e6-927d-37481528f171)

Attempted: vde2

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-vde2-2.3.2.drv-0/vde2-2.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-vde2-2.3.2.drv-0/vde2-2.3.2'
post-installation fixup
gzipping man pages under /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/share/man/
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/lib  /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/bin  /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/sbin
patching script interpreter paths in /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2
/nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/lib/python2.7/site-packages/VdePlug.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/rr6d8wwhvkczf9ax9sc0kcsh0ndnn7zp-python-2.7.14/bin/python"
moving /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/sbin/* to /nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2/bin
/nix/store/m0kbz5y0vj4macc4c8gdflldlkyghwvf-vde2-2.3.2
```
