From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 23:10:27 +0000
Message-ID: <44840.c412228924@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412228924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=de28066d-2991-4a01-9bd2-7834f3da8539)

Attempted: mruby

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1
shrinking /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/bin/mruby-strip
shrinking /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/bin/mirb
shrinking /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/bin/mruby
shrinking /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/bin/mrbc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/lib  /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1/bin
patching script interpreter paths in /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1
checking for references to /build in /nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1...
/nix/store/2mkbal8lid2jiq9mkp98c87kk9vdxrav-mruby-1.4.1
```
