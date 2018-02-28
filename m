From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0 -> 2.0.4
Date: Wed, 28 Feb 2018 05:23:18 +0000
Message-ID: <36099.c369125385@nixpkgs.nixlore.dev>
In-Reply-To: <36099@nixpkgs.nixlore.dev>
References: <36099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36099#issuecomment-369125385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36099&attempt_id=c4168b90-7782-4501-b2a5-98947cb8a442)

Partial log (click to expand)
```
shrinking /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/lib/yaws-2.0.4/priv/epam
shrinking /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/lib/yaws-2.0.4/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/lib/yaws-2.0.4/priv/lib/setuid_drv.so
gzipping man pages under /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/lib  /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/bin 
patching script interpreter paths in /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4
/nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-yaws-2.0.4.drv-0 in /nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4...
/nix/store/946hqpkgmb964ilf2sbk9ln4kfy7jnkr-yaws-2.0.4
```
