From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 23:03:20 +0000
Message-ID: <44840.c412227933@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412227933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=1ec8c6f7-e9fc-4d0c-bcc0-a423636765f7)

Attempted: mruby

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1
shrinking /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/bin/mruby
shrinking /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/bin/mirb
shrinking /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/bin/mrbc
shrinking /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/bin/mruby-strip
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/lib  /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1/bin
patching script interpreter paths in /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1
checking for references to /build in /nix/store/1xnkrp67b7grk6jznf98kbj8fcrh3q6v-mruby-1.4.1...
```
