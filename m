From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.5 -> 1.6.6
Date: Fri, 16 Mar 2018 03:55:52 +0000
Message-ID: <37146.c373596266@nixpkgs.nixlore.dev>
In-Reply-To: <37146@nixpkgs.nixlore.dev>
References: <37146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37146#issuecomment-373596266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37146&attempt_id=6bdd697c-7e02-4d00-8d68-a5770d64d1a8)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/lib/znc/stickychan.so
shrinking /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/lib/znc/chansaver.so
shrinking /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/lib/znc/webadmin.so
gzipping man pages under /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/lib  /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/bin
patching script interpreter paths in /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6
/nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6...
/nix/store/kgwglg17nwr6sj4z1si7yq9lrxfagnkc-znc-1.6.6
```
