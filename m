From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.3 -> 1.1
Date: Mon, 30 Apr 2018 23:22:15 +0000
Message-ID: <39770.c385557435@nixpkgs.nixlore.dev>
In-Reply-To: <39770@nixpkgs.nixlore.dev>
References: <39770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39770#issuecomment-385557435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39770&attempt_id=da12153f-2889-4eed-ac4d-c1d495660816)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2kv6826n4cf9297m00lq9fy6bzpy9lns-git-remote-gcrypt-1.1/bin
patching script interpreter paths in /nix/store/2kv6826n4cf9297m00lq9fy6bzpy9lns-git-remote-gcrypt-1.1
/nix/store/2kv6826n4cf9297m00lq9fy6bzpy9lns-git-remote-gcrypt-1.1/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2kv6826n4cf9297m00lq9fy6bzpy9lns-git-remote-gcrypt-1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/wzsc13i8qs54fxss2lpm25z4c24bl7ij-git-remote-gcrypt-1.1-man
gzipping man pages under /nix/store/wzsc13i8qs54fxss2lpm25z4c24bl7ij-git-remote-gcrypt-1.1-man/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wzsc13i8qs54fxss2lpm25z4c24bl7ij-git-remote-gcrypt-1.1-man
checking for references to /build in /nix/store/wzsc13i8qs54fxss2lpm25z4c24bl7ij-git-remote-gcrypt-1.1-man...
/nix/store/2kv6826n4cf9297m00lq9fy6bzpy9lns-git-remote-gcrypt-1.1
```
