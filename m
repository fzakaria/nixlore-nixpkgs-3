From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 10:09:09 +0000
Message-ID: <49327.c433691779@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433691779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49327&attempt_id=869fbddc-44f2-49a1-b329-a7c37641b3ca)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0v4kkfzsmd8p9vmm40nf5y0a4mcdihkb-tmux-2.8/bin
patching script interpreter paths in /nix/store/0v4kkfzsmd8p9vmm40nf5y0a4mcdihkb-tmux-2.8
checking for references to /build in /nix/store/0v4kkfzsmd8p9vmm40nf5y0a4mcdihkb-tmux-2.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/z5bgn2kwk7s816dbyxv34x1lk2cf6nyl-tmux-2.8-man
gzipping man pages under /nix/store/z5bgn2kwk7s816dbyxv34x1lk2cf6nyl-tmux-2.8-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z5bgn2kwk7s816dbyxv34x1lk2cf6nyl-tmux-2.8-man
checking for references to /build in /nix/store/z5bgn2kwk7s816dbyxv34x1lk2cf6nyl-tmux-2.8-man...
/nix/store/0v4kkfzsmd8p9vmm40nf5y0a4mcdihkb-tmux-2.8
```
