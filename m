From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add dmenu dependency
Date: Thu, 22 Mar 2018 09:43:59 +0000
Message-ID: <37492.c375236373@nixpkgs.nixlore.dev>
In-Reply-To: <37492@nixpkgs.nixlore.dev>
References: <37492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37492#issuecomment-375236373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37492&attempt_id=e0a7b5e5-68d9-484f-9145-afd62e8dccf9)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1
shrinking /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1/bin/.st-wrapped
gzipping man pages under /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1/bin
patching script interpreter paths in /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1
checking for references to /build in /nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1...
/nix/store/397cdzq5na4p62sw4qjzrdih83n6z6lk-st-0.8.1
```
