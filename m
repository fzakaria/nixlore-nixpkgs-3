From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.4 -> 1.0.5
Date: Thu, 28 Jun 2018 03:03:39 +0000
Message-ID: <42701.c400896036@nixpkgs.nixlore.dev>
In-Reply-To: <42701@nixpkgs.nixlore.dev>
References: <42701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42701#issuecomment-400896036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42701&attempt_id=236862d0-9bfc-4261-bb6e-4c9fec33de93)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/7k6cxyiwhy6g4k9anm5vjshvw7w718k5-brotli-1.0.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib
shrinking /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib/lib/libbrotlicommon.so.1.0.5
shrinking /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib/lib/libbrotlienc.so.1.0.5
shrinking /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib/lib/libbrotlidec.so.1.0.5
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib/lib
patching script interpreter paths in /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib
checking for references to /build in /nix/store/i3kr8qfkgcd8vbss9rjzm3vbqil0ahfh-brotli-1.0.5-lib...
/nix/store/ldkrlmdljjlagzqlx7r0hg2a40qwrpks-brotli-1.0.5
```
