From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.4 -> 12.0.1
Date: Wed, 08 Aug 2018 04:45:22 +0000
Message-ID: <44667.c411283665@nixpkgs.nixlore.dev>
In-Reply-To: <44667@nixpkgs.nixlore.dev>
References: <44667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44667#issuecomment-411283665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44667&attempt_id=07bad08a-0c3b-480b-9d4d-b8b7a3718c1e)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/bin/sar
shrinking /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/lib/sa/sadc
gzipping man pages under /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/lib  /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/bin
patching script interpreter paths in /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1
/nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1...
/nix/store/6vnsg532ik3hpsxcfqb2bx59apkx3xva-sysstat-12.0.1
```
