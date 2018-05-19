From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Sat, 19 May 2018 05:33:20 +0000
Message-ID: <40470.c390380961@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-390380961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=7df4ac19-203c-4a25-879a-3f48210b33cf)

Attempted: libnl

Partial log (click to expand)
```
checking for references to /build in /nix/store/g9ykdbfa8gaacc80w41qybq94yspzl08-libnl-3.4.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py
shrinking /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/genl/_capi.so
shrinking /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/route/_capi.so
shrinking /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py/lib/python2.7/site-packages/netlink/_capi.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py/lib
patching script interpreter paths in /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py
checking for references to /build in /nix/store/08p2afxgfpmrpzm5g181ymnys4zvjcj8-libnl-3.4.0-py...
/nix/store/bq6pfvzdwcd6rqvz9z0z9n2k8iaycdfi-libnl-3.4.0-bin
```
