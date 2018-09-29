From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.41 -> 2.42
Date: Sat, 29 Sep 2018 19:48:37 +0000
Message-ID: <47329.c425671160@nixpkgs.nixlore.dev>
In-Reply-To: <47329@nixpkgs.nixlore.dev>
References: <47329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47329#issuecomment-425671160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47329&attempt_id=093b37e7-3991-4af5-96d2-3d0442ac8827)

Attempted: selendroid, selenium-server-standalone

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cbixvwisax56ac983x6mvl883xc4mb8a-selendroid-standalone-0.17.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbixvwisax56ac983x6mvl883xc4mb8a-selendroid-standalone-0.17.0/bin
patching script interpreter paths in /nix/store/cbixvwisax56ac983x6mvl883xc4mb8a-selendroid-standalone-0.17.0
checking for references to /build in /nix/store/cbixvwisax56ac983x6mvl883xc4mb8a-selendroid-standalone-0.17.0...
/nix/store/cbixvwisax56ac983x6mvl883xc4mb8a-selendroid-standalone-0.17.0
/nix/store/9v2zcmqbqv110kr2y2nx57h5ypyh0sw5-selenium-server-standalone-3.6.0
```
