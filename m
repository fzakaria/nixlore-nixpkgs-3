From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.11 -> 2.3.12
Date: Thu, 09 Aug 2018 03:48:51 +0000
Message-ID: <44807.c411627943@nixpkgs.nixlore.dev>
In-Reply-To: <44807@nixpkgs.nixlore.dev>
References: <44807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44807#issuecomment-411627943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44807&attempt_id=b1dcb5f2-7b85-42b2-a1b1-ef1f87df137c)

Attempted: bear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12
shrinking /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12/lib/bear/libear.so
gzipping man pages under /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12/lib  /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12/bin
patching script interpreter paths in /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12
/nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q7gf377hxdvf8jpiq8zv9cbs7awmw10r-python-2.7.15/bin/python"
checking for references to /build in /nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12...
/nix/store/356q2jldl5y20xzd9y672kiibfycva3k-bear-2.3.12
```
