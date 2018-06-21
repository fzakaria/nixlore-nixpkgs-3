From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hub: remove go compiler from runtime closure
Date: Thu, 21 Jun 2018 23:10:39 +0000
Message-ID: <42354.c399271472@nixpkgs.nixlore.dev>
In-Reply-To: <42354@nixpkgs.nixlore.dev>
References: <42354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42354#issuecomment-399271472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42354&attempt_id=41a7a07f-e55a-4cdc-a231-e75cc60c900a)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
gzipping man pages under /nix/store/8rbsrv1bgm61rm414bl4rznr1gssrv40-hub-2.4.0-bin/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rbsrv1bgm61rm414bl4rznr1gssrv40-hub-2.4.0-bin/bin
patching script interpreter paths in /nix/store/8rbsrv1bgm61rm414bl4rznr1gssrv40-hub-2.4.0-bin
checking for references to /build in /nix/store/8rbsrv1bgm61rm414bl4rznr1gssrv40-hub-2.4.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/cknsbll9z1hm7rajnibrg1shg8xc6ic9-hub-2.4.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cknsbll9z1hm7rajnibrg1shg8xc6ic9-hub-2.4.0
checking for references to /build in /nix/store/cknsbll9z1hm7rajnibrg1shg8xc6ic9-hub-2.4.0...
/nix/store/8rbsrv1bgm61rm414bl4rznr1gssrv40-hub-2.4.0-bin
```
