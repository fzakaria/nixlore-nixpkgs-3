From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: override GOPASS_CONFIG to fix completion generation
Date: Fri, 22 Jun 2018 22:50:27 +0000
Message-ID: <42400.c399603978@nixpkgs.nixlore.dev>
In-Reply-To: <42400@nixpkgs.nixlore.dev>
References: <42400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42400#issuecomment-399603978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42400&attempt_id=43fe2167-683c-45a6-ac08-251698047e23)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gzbra6nk3x4bjnsh7qpcmzsw764g9k5c-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/gzbra6nk3x4bjnsh7qpcmzsw764g9k5c-gopass-1.8.1-bin
checking for references to /build in /nix/store/gzbra6nk3x4bjnsh7qpcmzsw764g9k5c-gopass-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/5gs1rvmwj8pkqnsdgb65wbkjk5wbirhy-gopass-1.8.1
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5gs1rvmwj8pkqnsdgb65wbkjk5wbirhy-gopass-1.8.1
/nix/store/5gs1rvmwj8pkqnsdgb65wbkjk5wbirhy-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/5gs1rvmwj8pkqnsdgb65wbkjk5wbirhy-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5gs1rvmwj8pkqnsdgb65wbkjk5wbirhy-gopass-1.8.1...
/nix/store/gzbra6nk3x4bjnsh7qpcmzsw764g9k5c-gopass-1.8.1-bin
```
