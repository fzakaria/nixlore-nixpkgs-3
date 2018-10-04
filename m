From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: fixup zsh autocompletion
Date: Thu, 04 Oct 2018 06:54:17 +0000
Message-ID: <47854.c426905630@nixpkgs.nixlore.dev>
In-Reply-To: <47854@nixpkgs.nixlore.dev>
References: <47854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47854#issuecomment-426905630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47854&attempt_id=97d47076-ce20-4631-be89-e7eacfe50aef)

Attempted: khard

Partial log (click to expand)
```
Successfully installed khard-0.12.2
/build/khard-0.12.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2/lib  /nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2/bin
patching script interpreter paths in /nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2
checking for references to /build in /nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2...
wrapping `/nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2/bin/khard'...
/nix/store/c5rl4n89wzmgqpf95jswxwpyd9v5na8n-khard-0.12.2
```
