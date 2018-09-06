From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.0.0 -> 6.0.1
Date: Thu, 06 Sep 2018 18:06:07 +0000
Message-ID: <46170.c419188885@nixpkgs.nixlore.dev>
In-Reply-To: <46170@nixpkgs.nixlore.dev>
References: <46170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46170#issuecomment-419188885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46170&attempt_id=9efae96b-fc21-43e6-b967-4106ebd85eb2)

Attempted: varnish6

Partial log (click to expand)
```
/nix/store/cyzccfahdk53295zq0mxcwl97a88jwpx-varnish-6.0.1/share/varnish/vmodtool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/cyzccfahdk53295zq0mxcwl97a88jwpx-varnish-6.0.1/share/varnish/vsctool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
moving /nix/store/cyzccfahdk53295zq0mxcwl97a88jwpx-varnish-6.0.1/sbin/* to /nix/store/cyzccfahdk53295zq0mxcwl97a88jwpx-varnish-6.0.1/bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yj05h8nqbd7qa66n00ypwxh40j3kjnr-varnish-6.0.1-dev/lib
patching script interpreter paths in /nix/store/9yj05h8nqbd7qa66n00ypwxh40j3kjnr-varnish-6.0.1-dev
gzipping man pages under /nix/store/jm4f09qmk82bw3pfid2v8i21xi7785qp-varnish-6.0.1-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jm4f09qmk82bw3pfid2v8i21xi7785qp-varnish-6.0.1-man
/nix/store/cyzccfahdk53295zq0mxcwl97a88jwpx-varnish-6.0.1
```
