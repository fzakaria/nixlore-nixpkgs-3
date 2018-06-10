From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.7 -> 2.2.8
Date: Sun, 10 Jun 2018 22:19:07 +0000
Message-ID: <41808.c396086614@nixpkgs.nixlore.dev>
In-Reply-To: <41808@nixpkgs.nixlore.dev>
References: <41808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41808#issuecomment-396086614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41808&attempt_id=c81ce6c8-d253-4b86-9e8b-7b66b535f338)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/bin/kbxutil
gzipping man pages under /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/lib  /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/libexec  /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/bin  /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8
/nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8...
moving /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/sbin/* to /nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8/bin
/nix/store/v9qmbjf8mkwxbc0zc3mgv3pc5cghrf79-gnupg-2.2.8
```
