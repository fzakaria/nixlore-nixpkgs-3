From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.7 -> 4.9.8
Date: Thu, 06 Sep 2018 18:08:31 +0000
Message-ID: <46175.c419189590@nixpkgs.nixlore.dev>
In-Reply-To: <46175@nixpkgs.nixlore.dev>
References: <46175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46175#issuecomment-419189590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46175&attempt_id=797da436-0fb2-47a3-ac41-763c6d175803)

Attempted: uftp

Partial log (click to expand)
```
clang  -g -Wall -DHAS_GETIFADDRS   -o uftp_keymgt uftp_keymgt.o uftp_common.o encrypt_openssl.o -lc -lm -lcrypto
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip95317zbigz0aiwkww1bbmah26ndy3k-uftp-4.9.8/bin
patching script interpreter paths in /nix/store/ip95317zbigz0aiwkww1bbmah26ndy3k-uftp-4.9.8
gzipping man pages under /nix/store/xkhwg71x3ar0fzah26zkqwhnkx5ibkrq-uftp-4.9.8-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xkhwg71x3ar0fzah26zkqwhnkx5ibkrq-uftp-4.9.8-man
/nix/store/ip95317zbigz0aiwkww1bbmah26ndy3k-uftp-4.9.8
```
