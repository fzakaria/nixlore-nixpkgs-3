From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.60.0 -> 7.61.0
Date: Tue, 17 Jul 2018 03:29:54 +0000
Message-ID: <43639.c405448456@nixpkgs.nixlore.dev>
In-Reply-To: <43639@nixpkgs.nixlore.dev>
References: <43639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43639#issuecomment-405448456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43639&attempt_id=c08835c4-9a7c-4638-8e3b-315802a2dd2b)

Attempted: pkgsMusl.curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9v7lcmcsi4vfa6sr87r8hma4vmrjxvsw-curl-7.61.0-man
checking for references to /build in /nix/store/9v7lcmcsi4vfa6sr87r8hma4vmrjxvsw-curl-7.61.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/l3li12p28m02ggl1amqm864p8yizxxcb-curl-7.61.0-devdoc
gzipping man pages under /nix/store/l3li12p28m02ggl1amqm864p8yizxxcb-curl-7.61.0-devdoc/share/man/
patching script interpreter paths in /nix/store/l3li12p28m02ggl1amqm864p8yizxxcb-curl-7.61.0-devdoc
checking for references to /build in /nix/store/l3li12p28m02ggl1amqm864p8yizxxcb-curl-7.61.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/92y3sdm44sc50jm62ckzk1ha8lvhdxpg-curl-7.61.0-debug
patching script interpreter paths in /nix/store/92y3sdm44sc50jm62ckzk1ha8lvhdxpg-curl-7.61.0-debug
checking for references to /build in /nix/store/92y3sdm44sc50jm62ckzk1ha8lvhdxpg-curl-7.61.0-debug...
/nix/store/kvj81kqgjvwhj3qz6aln72mrjfzc3379-curl-7.61.0-bin
```
