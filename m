From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z88dk: init at unstable-2018-02-20
Date: Tue, 20 Feb 2018 22:03:06 +0000
Message-ID: <35244.c367136004@nixpkgs.nixlore.dev>
In-Reply-To: <35244@nixpkgs.nixlore.dev>
References: <35244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35244#issuecomment-367136004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35244&attempt_id=6c0c8534-ec86-47e5-8015-295b1c0c66e8)

Partial log (click to expand)
```
<       ld      e,l
---
>       ld      a,e
>       and     18
>       ld      e,a
make[1]: *** [Makefile:28: Issue_510_long_and.opt] Error 1
make[1]: Leaving directory '/build/source/testsuite'
make: *** [Makefile:135: testsuite] Error 2
builder for '/nix/store/k8i83lh634n6yjpfx5aqls6y8bk5w07h-z88dk-20180217.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/k8i83lh634n6yjpfx5aqls6y8bk5w07h-z88dk-20180217.drv' failed
```
