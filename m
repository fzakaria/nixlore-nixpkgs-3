From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.9 -> 0.11
Date: Sat, 10 Nov 2018 17:28:45 +0000
Message-ID: <50195.c437600857@nixpkgs.nixlore.dev>
In-Reply-To: <50195@nixpkgs.nixlore.dev>
References: <50195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50195#issuecomment-437600857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50195&attempt_id=81e77543-f37c-47f3-9276-809469a7fdf3)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/bin/monitor-ead'...
shrinking RPATHs of ELF executables and libraries in /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11
shrinking /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/libexec/iwd
shrinking /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/bin/iwctl
shrinking /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/bin/iwmon
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/lib  /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/libexec  /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11/bin
patching script interpreter paths in /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11
checking for references to /build in /nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11...
/nix/store/an4394b1g8k6zxpz04sx414jnva96wqc-iwd-0.11
```
