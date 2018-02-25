From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: 5.5 -> 5.6
Date: Sun, 25 Feb 2018 21:53:42 +0000
Message-ID: <35570.c368348404@nixpkgs.nixlore.dev>
In-Reply-To: <35570@nixpkgs.nixlore.dev>
References: <35570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35570#issuecomment-368348404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35570&attempt_id=4c493e79-3329-44d1-941e-7c1ca60d8a13)

Partial log (click to expand)
```
shrinking /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/lib/brltty/libbrlttybvs.so
shrinking /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/lib/python3.6/site-packages/brlapi.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/lib/libbrlapi.so.0.6.7
gzipping man pages under /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/lib  /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/bin 
patching script interpreter paths in /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6
/nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6/etc/brltty/Contraction/latex-access.ctb: interpreter directive changed from "/usr/bin/python" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python"
checking for references to /tmp/nix-build-brltty-5.6.drv-0 in /nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6...
/nix/store/4zz86z1wi6k5nny7wiyqngpm8d94k9r7-brltty-5.6
```
