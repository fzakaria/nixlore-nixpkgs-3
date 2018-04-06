From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Fri, 06 Apr 2018 10:23:57 +0000
Message-ID: <33999.c379213187@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-379213187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33999&attempt_id=dc92ce1d-26e9-450f-beb8-4a0fc5eb1f7a)

Attempted: innoextract

Partial log (click to expand)
```
-- Installing: /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6/share/man/man1/innoextract.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6
shrinking /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6/bin/innoextract
gzipping man pages under /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6/bin
patching script interpreter paths in /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6
checking for references to /tmp/nix-build-innoextract-1.6.drv-0 in /nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6...
/nix/store/hkvj3ncbc7x3akfavhmj107ny303hwjk-innoextract-1.6
```
