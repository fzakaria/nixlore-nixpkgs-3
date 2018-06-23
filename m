From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.65.0 -> 0.66.0
Date: Sat, 23 Jun 2018 20:41:57 +0000
Message-ID: <42460.c399709476@nixpkgs.nixlore.dev>
In-Reply-To: <42460@nixpkgs.nixlore.dev>
References: <42460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42460#issuecomment-399709476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42460&attempt_id=595236ae-69e4-4401-ab25-847ae65fa88b)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/cgsca7brl8gxnlc1xaxdsyizbdlmha2q-poppler-utils-0.66.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cgsca7brl8gxnlc1xaxdsyizbdlmha2q-poppler-utils-0.66.0/lib  /nix/store/cgsca7brl8gxnlc1xaxdsyizbdlmha2q-poppler-utils-0.66.0/bin
patching script interpreter paths in /nix/store/cgsca7brl8gxnlc1xaxdsyizbdlmha2q-poppler-utils-0.66.0
checking for references to /build in /nix/store/cgsca7brl8gxnlc1xaxdsyizbdlmha2q-poppler-utils-0.66.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/bkpbwcp4yag4a9d8s75hym2jvhvm2cdq-poppler-utils-0.66.0-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkpbwcp4yag4a9d8s75hym2jvhvm2cdq-poppler-utils-0.66.0-dev/lib
patching script interpreter paths in /nix/store/bkpbwcp4yag4a9d8s75hym2jvhvm2cdq-poppler-utils-0.66.0-dev
checking for references to /build in /nix/store/bkpbwcp4yag4a9d8s75hym2jvhvm2cdq-poppler-utils-0.66.0-dev...
```
