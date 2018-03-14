From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 09:31:55 +0000
Message-ID: <36960.c372957821@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372957821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=cf12f956-9ab2-4eec-8b1a-cb05f9622851)

Attempted: mlterm

Partial log (click to expand)
```
shrinking /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/lib/libmef.so.1.0.0
shrinking /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/libexec/mlterm/mlconfig
shrinking /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/libexec/mlterm/mlterm-menu
shrinking /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/libexec/mlterm/mlimgloader
gzipping man pages under /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/lib  /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/libexec  /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4/bin
patching script interpreter paths in /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4
checking for references to /build in /nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4...
/nix/store/a791y8pd3xnkkg7jglr5waaxin89gs7f-mlterm-3.8.4
```
