From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 2.5.2 -> 2.5.3
Date: Thu, 26 Apr 2018 03:49:01 +0000
Message-ID: <39518.c384504389@nixpkgs.nixlore.dev>
In-Reply-To: <39518@nixpkgs.nixlore.dev>
References: <39518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39518#issuecomment-384504389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39518&attempt_id=15cbb044-fc52-4d61-a5e2-5c3976df0da1)

Attempted: xmrig

Partial log (click to expand)
```
install: creating directory '/nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3/bin'
'xmrig' -> '/nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3/bin/xmrig'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3
shrinking /nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3/bin/xmrig
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3/bin
patching script interpreter paths in /nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3
checking for references to /build in /nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3...
/nix/store/283k8q7v5fd0cbdn8lh98z1mxa6rnn4f-xmrig-2.5.3
```
