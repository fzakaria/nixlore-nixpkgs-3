From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.8.1 -> 3.10.0
Date: Wed, 04 Jul 2018 04:58:33 +0000
Message-ID: <42979.c402363232@nixpkgs.nixlore.dev>
In-Reply-To: <42979@nixpkgs.nixlore.dev>
References: <42979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42979#issuecomment-402363232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42979&attempt_id=bc729e0f-0586-4f9a-8163-1aadbff256a5)

Attempted: nomacs

Partial log (click to expand)
```
shrinking /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0/lib/libnomacsCore.so.3.10.0
shrinking /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0/bin/.nomacs-wrapped
gzipping man pages under /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0/lib  /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0/bin
patching script interpreter paths in /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0
checking for references to /build in /nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/8yv505hiyf052cjs0g66dbsvcy3xy0jb-nomacs-3.10.0
```
