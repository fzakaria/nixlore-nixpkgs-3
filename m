From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.4.2 -> 5.5
Date: Mon, 09 Apr 2018 15:43:24 +0000
Message-ID: <38652.c379797560@nixpkgs.nixlore.dev>
In-Reply-To: <38652@nixpkgs.nixlore.dev>
References: <38652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38652#issuecomment-379797560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38652&attempt_id=47323b2b-db50-43c7-bf61-088fc6903249)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/lib/zsh/5.5/zsh/pcre.so
shrinking /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/lib/zsh/5.5/zsh/system.so
shrinking /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/lib/zsh/5.5/zsh/compctl.so
gzipping man pages under /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/lib  /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/bin
patching script interpreter paths in /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5
/nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5/share/zsh/5.5/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-zsh-5.5.drv-0 in /nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5...
/nix/store/k3zg9hm6w0xwj5rgkcmpjv9767f34qmd-zsh-5.5
```
