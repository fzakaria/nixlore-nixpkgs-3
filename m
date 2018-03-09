From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 03:32:38 +0000
Message-ID: <36598.c371703029@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371703029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=a9830b4d-1075-4a85-ac52-9e38e6d19023)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5s83xxdxff44qqldiqysh73zz9lm5rwi-imlib2-1.5.0/lib 
patching script interpreter paths in /nix/store/5s83xxdxff44qqldiqysh73zz9lm5rwi-imlib2-1.5.0
checking for references to /tmp/nix-build-imlib2-1.5.0.drv-0 in /nix/store/5s83xxdxff44qqldiqysh73zz9lm5rwi-imlib2-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev/lib  /nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev/bin 
patching script interpreter paths in /nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev
/nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-imlib2-1.5.0.drv-0 in /nix/store/xcwjh5h0nbh2w94y99v399srr4546xp2-imlib2-1.5.0-dev...
/nix/store/jdbdywna7az8ppc0wyf7602hg4k5rp7m-imlib2-1.5.0-bin
```
