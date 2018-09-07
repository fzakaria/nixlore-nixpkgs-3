From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-imerge: 1.0.0 -> 1.1.0
Date: Fri, 07 Sep 2018 05:31:09 +0000
Message-ID: <46281.c419327516@nixpkgs.nixlore.dev>
In-Reply-To: <46281@nixpkgs.nixlore.dev>
References: <46281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46281#issuecomment-419327516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46281&attempt_id=8b4ed904-7c5d-4a73-82e4-b7e80aee0bcd)

Attempted: gitAndTools.git-imerge

Partial log (click to expand)
```
install git-imerge /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0/bin
cp -f git-imerge.bashcomplete /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0/etc/bash_completion.d/git-imerge
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0/bin
patching script interpreter paths in /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0
/nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0/bin/git-imerge: interpreter directive changed from " /usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0...
/nix/store/fcmrm9qylbcn4q88jk9y154hfk7dvlhi-git-imerge-1.1.0
```
