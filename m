From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.5.0 -> 3.6.1
Date: Wed, 03 Oct 2018 21:48:11 +0000
Message-ID: <47818.c426815257@nixpkgs.nixlore.dev>
In-Reply-To: <47818@nixpkgs.nixlore.dev>
References: <47818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47818#issuecomment-426815257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47818&attempt_id=e1531481-8cab-49a3-b026-c8290487998f)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/lib/copyq/plugins/libitemencrypted.so
shrinking /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/lib/copyq/plugins/libitemdata.so
shrinking /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/bin/copyq
gzipping man pages under /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/lib  /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1/bin
patching script interpreter paths in /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1
checking for references to /build in /nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1...
postPatchMkspecs
/nix/store/82pnnxsn5m797xy08vx304h0vx4ivjyn-CopyQ-3.6.1
```
