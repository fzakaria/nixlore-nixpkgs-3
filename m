From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udftools: 1.0.0b3 -> 2.0
Date: Fri, 24 Aug 2018 13:28:43 +0000
Message-ID: <45583.c415758807@nixpkgs.nixlore.dev>
In-Reply-To: <45583@nixpkgs.nixlore.dev>
References: <45583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45583#issuecomment-415758807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45583&attempt_id=96f03532-f635-4b7b-a7fd-36b7b1eca85f)

Attempted: udftools

Partial log (click to expand)
```
shrinking /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/sbin/pktsetup
shrinking /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/sbin/mkudffs
shrinking /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/sbin/udflabel
gzipping man pages under /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/lib  /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/bin  /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/sbin
patching script interpreter paths in /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0
checking for references to /build in /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0...
moving /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/sbin/* to /nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0/bin
/nix/store/8jcvznyzmzmbk5mmr6s5ry9shyai0vsw-udftools-2.0
```
