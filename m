From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.60.0 -> 7.61.0
Date: Mon, 16 Jul 2018 20:25:05 +0000
Message-ID: <43639.c405370264@nixpkgs.nixlore.dev>
In-Reply-To: <43639@nixpkgs.nixlore.dev>
References: <43639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43639#issuecomment-405370264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43639&attempt_id=5ebec522-c092-4085-b982-a77993317ae7)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vc3kgn2zhxrki87vyc0sxgdzjfq6kq7s-curl-7.61.0-man
checking for references to /build in /nix/store/vc3kgn2zhxrki87vyc0sxgdzjfq6kq7s-curl-7.61.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/fpnvawy5p904d5n40aw51xwv5ckpm2qd-curl-7.61.0-devdoc
gzipping man pages under /nix/store/fpnvawy5p904d5n40aw51xwv5ckpm2qd-curl-7.61.0-devdoc/share/man/
patching script interpreter paths in /nix/store/fpnvawy5p904d5n40aw51xwv5ckpm2qd-curl-7.61.0-devdoc
checking for references to /build in /nix/store/fpnvawy5p904d5n40aw51xwv5ckpm2qd-curl-7.61.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/gkhzf06b79zqilw7xhn1aak7djmgh273-curl-7.61.0-debug
patching script interpreter paths in /nix/store/gkhzf06b79zqilw7xhn1aak7djmgh273-curl-7.61.0-debug
checking for references to /build in /nix/store/gkhzf06b79zqilw7xhn1aak7djmgh273-curl-7.61.0-debug...
/nix/store/hsy86fzzfcqvjff4aiqg478hfgzp60lk-curl-7.61.0-bin
```
