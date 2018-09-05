From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.39 -> 1.12.43; goffice: 0.10.39 -> 0.10.43
Date: Wed, 05 Sep 2018 06:23:26 +0000
Message-ID: <46088.c418613107@nixpkgs.nixlore.dev>
In-Reply-To: <46088@nixpkgs.nixlore.dev>
References: <46088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46088#issuecomment-418613107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46088&attempt_id=5033a4b9-0a6e-4213-85c0-6f86b8c93727)

Attempted: gnumeric

Partial log (click to expand)
```
shrinking /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/bin/.gnumeric-1.12.43-wrapped
shrinking /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/bin/ssconvert
shrinking /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/bin/ssgrep
shrinking /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/bin/ssindex
gzipping man pages under /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/lib  /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/bin
patching script interpreter paths in /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43
/nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43/lib/gnumeric/1.12.43/plugins/perl-func/perl_func.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/lscl1nk3qf3jnpg2zxn2v1k3j7c03cp2-gnumeric-1.12.43...
```
