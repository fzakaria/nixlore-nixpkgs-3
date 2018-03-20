From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: 1.2.2 -> 1.3.0
Date: Tue, 20 Mar 2018 17:30:34 +0000
Message-ID: <37466.c374686935@nixpkgs.nixlore.dev>
In-Reply-To: <37466@nixpkgs.nixlore.dev>
References: <37466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37466#issuecomment-374686935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37466&attempt_id=dca09c84-c0ef-40f6-9134-bef7bcb26b01)

Attempted: lastpass-cli

Partial log (click to expand)
```
[100%] Built target install-doc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0
shrinking /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0/bin/lpass
gzipping man pages under /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0/bin
patching script interpreter paths in /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0
checking for references to /tmp/nix-build-lastpass-cli-1.3.0.drv-0 in /nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0...
/nix/store/qb7j0v6p1g7cqfshkq02amrfijzfx7w2-lastpass-cli-1.3.0
```
