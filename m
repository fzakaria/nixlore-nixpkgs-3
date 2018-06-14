From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.1 -> 4.0.2
Date: Thu, 14 Jun 2018 06:27:24 +0000
Message-ID: <41969.c397185528@nixpkgs.nixlore.dev>
In-Reply-To: <41969@nixpkgs.nixlore.dev>
References: <41969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41969#issuecomment-397185528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41969&attempt_id=e42fdf50-b631-451f-b18a-d1bc56e1892c)

Attempted: qrencode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2
shrinking /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2/bin/qrencode
shrinking /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2/lib/libqrencode.so.4.0.2
gzipping man pages under /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2/lib  /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2/bin
patching script interpreter paths in /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2
checking for references to /build in /nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2...
/nix/store/cywxaw8h01kh5rvkhx7bh2738icds31s-qrencode-4.0.2
```
