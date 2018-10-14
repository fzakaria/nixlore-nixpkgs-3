From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 18:15:58 +0000
Message-ID: <39125.c429649045@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429649045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=c159879c-cce4-4159-a6d3-6eb3721d70ee)

Attempted: qgis

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1/lib  /nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1/bin
patching script interpreter paths in /nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1
/nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1/bin/liblas-config: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1/lib/liblas.2.4.0.dylib: fixing dylib
/nix/store/vp109d9wz2pzc6h96rqpip5czdlrnn5d-libLAS-1.8.1/lib/liblas_c.2.4.0.dylib: fixing dylib
cannot build derivation '/nix/store/xgi5xhbgv2s1k8zw9i4w4vjmrvdnnlkd-grass-7.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i8kwrirc6j9bjni36iqhdqdwflj3gq1k-qgis-2.18.22.drv': 2 dependencies couldn't be built
error: build of '/nix/store/i8kwrirc6j9bjni36iqhdqdwflj3gq1k-qgis-2.18.22.drv' failed
```
