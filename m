From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.5 -> 2.3.6
Date: Wed, 21 Mar 2018 11:36:43 +0000
Message-ID: <37551.c374908676@nixpkgs.nixlore.dev>
In-Reply-To: <37551@nixpkgs.nixlore.dev>
References: <37551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37551#issuecomment-374908676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37551&attempt_id=505ed367-32cb-4931-8f59-b237446bf4bc)

Attempted: unixODBC

Partial log (click to expand)
```
shrinking /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/bin/isql
shrinking /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/lib/libodbccr.so.2.0.0
shrinking /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/lib/libodbc.so.2.0.0
shrinking /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/lib/libodbcinst.so.2.0.0
gzipping man pages under /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/lib  /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6/bin
patching script interpreter paths in /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6
checking for references to /build in /nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6...
/nix/store/2nrkf0wb7lk8qa5g39f1ykvf74qka1xq-unixODBC-2.3.6
```
