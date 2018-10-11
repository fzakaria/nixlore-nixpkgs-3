From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.7.0 -> 6.8.0
Date: Thu, 11 Oct 2018 10:54:57 +0000
Message-ID: <47736.c428911455@nixpkgs.nixlore.dev>
In-Reply-To: <47736@nixpkgs.nixlore.dev>
References: <47736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47736#issuecomment-428911455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47736&attempt_id=bfb55403-7a52-418f-9ead-be76e009d557)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp3xp09hpfnp1zbwk513pr9n8a5fslv3-pmd-6.8.0/lib  /nix/store/qp3xp09hpfnp1zbwk513pr9n8a5fslv3-pmd-6.8.0/bin
patching script interpreter paths in /nix/store/qp3xp09hpfnp1zbwk513pr9n8a5fslv3-pmd-6.8.0
/nix/store/qp3xp09hpfnp1zbwk513pr9n8a5fslv3-pmd-6.8.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/qp3xp09hpfnp1zbwk513pr9n8a5fslv3-pmd-6.8.0
```
