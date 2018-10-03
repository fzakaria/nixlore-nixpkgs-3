From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.3 -> 1.2.4
Date: Wed, 03 Oct 2018 11:17:19 +0000
Message-ID: <47730.c426599665@nixpkgs.nixlore.dev>
In-Reply-To: <47730@nixpkgs.nixlore.dev>
References: <47730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47730#issuecomment-426599665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47730&attempt_id=7c27a3bd-2f7a-48da-99ea-a5f0f8c36e69)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/lib/qmmp/Input/libflac.so
shrinking /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/lib/qmmp/Input/libmad.so
shrinking /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/lib/libqmmpui.so.1.2.4
shrinking /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/lib/libqmmp.so.1.2.4
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/lib  /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4/bin
patching script interpreter paths in /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4
checking for references to /build in /nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4...
postPatchMkspecs
/nix/store/agdgcykb66s5hq81dyd1k3gvrxhwcxa4-qmmp-1.2.4
```
