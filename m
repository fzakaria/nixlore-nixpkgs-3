From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update putty derivation
Date: Tue, 17 Mar 2015 15:25:52 +0000
Message-ID: <6850.c82411637@nixpkgs.nixlore.dev>
In-Reply-To: <6850@nixpkgs.nixlore.dev>
References: <6850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6850#issuecomment-82411637
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we go:

``` sh
# tony at lenovo in ~/repo/perso/nixpkgs on git:update-putty-derivation o [16:20:20]
$ nix-build -A putty
these derivations will be built:
/nix/store/71zjyy5lfbd8mnpxcv2z90qn3ykxs46m-putty-0.64.drv
building path (s) ‘/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64’
unpacking sources
unpacking source archive /nix/store/jmnnxrw3yknx6mvka9ycxbxi4pfc3ixp-putty-0.64.tar.gz
source root is putty-0.64
patching sources
...
glibPreFixupPhase
post-installation fixup
patching ELF executables and libraries in /nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/puttytel
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/puttygen
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/putty
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/pterm
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/psftp
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/pscp
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin/plink
gzipping man pages in /nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64
stripping (with flags -S) in /nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/lib  /nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/bin
strip:/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64/lib/gdk-pixbuf-loaders-2.0/putty-0.64/loaders.cache: File format not recognized
patching script interpreter paths in /nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64
/nix/store/1ckx7qv4vgrysqvyib07izk8s1wabvsf-putty-0.64
```

A small screenshot:
![screenshot_2015-03-17_16-25-08](https://cloud.githubusercontent.com/assets/718812/6690668/3ce178e4-ccc2-11e4-8f99-b699432d9e67.png)
