From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.10 -> 2.6.11
Date: Sat, 17 Mar 2018 01:01:24 +0000
Message-ID: <37202.c373881783@nixpkgs.nixlore.dev>
In-Reply-To: <37202@nixpkgs.nixlore.dev>
References: <37202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37202#issuecomment-373881783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37202&attempt_id=3000e18d-0536-46bd-b000-e6b318320262)

Attempted: imapfilter

Partial log (click to expand)
```
cp -f ../doc/imapfilter_config.5 /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/man/man5 && \
chmod 0644 /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/man/man5/imapfilter_config.5
make[1]: Leaving directory '/private/tmp/nix-build-imapfilter-2.6.11.drv-0/source/src'
post-installation fixup
moving /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/man to /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/share/man
gzipping man pages under /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11/bin
patching script interpreter paths in /nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11
/nix/store/h13j5ckkjbjx1wvgqv5mciv88cjc0229-imapfilter-2.6.11
```
