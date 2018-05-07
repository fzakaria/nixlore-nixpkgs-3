From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 332 -> 333
Date: Mon, 07 May 2018 03:10:44 +0000
Message-ID: <40058.c386945766@nixpkgs.nixlore.dev>
In-Reply-To: <40058@nixpkgs.nixlore.dev>
References: <40058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40058#issuecomment-386945766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40058&attempt_id=34347b3e-9a18-458c-a6f2-27f36efee7de)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/bin/.xterm-wrapped
shrinking /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/bin/.resize-wrapped
gzipping man pages under /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/lib  /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/bin
patching script interpreter paths in /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333
/nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333...
/nix/store/7j7rp5rnjwz82ha4309x4k2xfwx7wkrm-xterm-333
```
