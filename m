From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ipython: 5.6.0 -> 5.7.0
Date: Wed, 16 May 2018 06:55:21 +0000
Message-ID: <40576.c389414603@nixpkgs.nixlore.dev>
In-Reply-To: <40576@nixpkgs.nixlore.dev>
References: <40576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40576#issuecomment-389414603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40576&attempt_id=c36af8e0-44a5-49fa-918e-9fb0b24ae203)

Attempted: python2.pkgs.ipython_5

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-ipython-5.7.0.drv-0/ipython-5.7.0
post-installation fixup
gzipping man pages under /nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/lib  /nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/bin
patching script interpreter paths in /nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0
wrapping `/nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/bin/iptest'...
wrapping `/nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/bin/iptest2'...
wrapping `/nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/bin/ipython'...
wrapping `/nix/store/9l8s7y6nyjv5bhwl1lvmf55k71jpf24k-python2.7-ipython-5.7.0/bin/ipython2'...
```
