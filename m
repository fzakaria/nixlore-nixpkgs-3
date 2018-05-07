From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix vim plugin patch phase
Date: Mon, 07 May 2018 20:16:29 +0000
Message-ID: <40136.c387190819@nixpkgs.nixlore.dev>
In-Reply-To: <40136@nixpkgs.nixlore.dev>
References: <40136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40136#issuecomment-387190819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40136&attempt_id=b3f9102c-3b88-44fb-bc7a-6a221587e9ce)

Attempted: fzf

Partial log (click to expand)
```
/nix/store/qpy9nf8pg8yfpv9b26w3i5v96an5z8v2-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/qpy9nf8pg8yfpv9b26w3i5v96an5z8v2-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/qpy9nf8pg8yfpv9b26w3i5v96an5z8v2-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qpy9nf8pg8yfpv9b26w3i5v96an5z8v2-fzf-0.17.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/va7j3xn5d2lala4j6iffwc5mp5618403-fzf-0.17.3-man
gzipping man pages under /nix/store/va7j3xn5d2lala4j6iffwc5mp5618403-fzf-0.17.3-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/va7j3xn5d2lala4j6iffwc5mp5618403-fzf-0.17.3-man
checking for references to /build in /nix/store/va7j3xn5d2lala4j6iffwc5mp5618403-fzf-0.17.3-man...
/nix/store/b01hfbyz4kclzjygk44311d208crzm69-fzf-0.17.3-bin
```
