From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obliv-c: 0.0pre20170827 -> 0.0pre20180624
Date: Tue, 28 Aug 2018 05:01:19 +0000
Message-ID: <45691.c416451917@nixpkgs.nixlore.dev>
In-Reply-To: <45691@nixpkgs.nixlore.dev>
References: <45691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45691#issuecomment-416451917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45691&attempt_id=a85045f8-2ee8-452c-ba87-2125ff6756fc)

Attempted: obliv-c

Partial log (click to expand)
```
shrinking /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/lib/ocaml/4.05.0/site-lib/cil/heapify.cmxs
shrinking /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/lib/ocaml/4.05.0/site-lib/cil/epicenter.cmxs
shrinking /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/lib/ocaml/4.05.0/site-lib/cil/blockinggraph.cmxs
shrinking /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/lib/libobliv.so
shrinking /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/bin/cilly.native
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/lib  /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624/bin
patching script interpreter paths in /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624
checking for references to /build in /nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624...
/nix/store/mfl7bnvsi5xavvjk81az9hj9jf4lj8h3-obliv-c-0.0pre20180624
```
