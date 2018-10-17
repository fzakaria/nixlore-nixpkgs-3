From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: add support for Python bindings
Date: Wed, 17 Oct 2018 05:53:27 +0000
Message-ID: <48603.c430498768@nixpkgs.nixlore.dev>
In-Reply-To: <48603@nixpkgs.nixlore.dev>
References: <48603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48603#issuecomment-430498768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48603&attempt_id=486d17b2-5e57-4867-a1fe-7a155c562259)

Attempted: python3.pkgs.lirc

Partial log (click to expand)
```
shrinking /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/sbin/lirc-lsplugins
shrinking /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/sbin/lircd
shrinking /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/sbin/lircmd
gzipping man pages under /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/lib  /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/bin  /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/sbin
patching script interpreter paths in /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1
checking for references to /build in /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1...
moving /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/sbin/* to /nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1/bin
/nix/store/860cwlbk7jrblxwrdcjq9y9bzpfxb8gg-lirc-0.10.1
```
