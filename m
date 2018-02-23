From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Fri, 23 Feb 2018 05:14:02 +0000
Message-ID: <35109.c367912045@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-367912045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=550ebf09-8b1e-4280-954b-cca38317d114)

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
cc -lnet -o arpoison `libnet-config --defines` -I/opt/local/include -L/opt/local/lib arpoison.c
installing
post-installation fixup
gzipping man pages under /nix/store/52hf5svy9c5p1ib3d2jl7345ipn4z5nn-arpoison-0.7/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/52hf5svy9c5p1ib3d2jl7345ipn4z5nn-arpoison-0.7/bin
patching script interpreter paths in /nix/store/52hf5svy9c5p1ib3d2jl7345ipn4z5nn-arpoison-0.7
/nix/store/52hf5svy9c5p1ib3d2jl7345ipn4z5nn-arpoison-0.7
```
