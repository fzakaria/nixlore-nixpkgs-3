From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcppt: 2.5.0 -> 2.9.0
Date: Fri, 12 Oct 2018 21:41:55 +0000
Message-ID: <48257.c429470639@nixpkgs.nixlore.dev>
In-Reply-To: <48257@nixpkgs.nixlore.dev>
References: <48257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48257#issuecomment-429470639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48257&attempt_id=0c7693a8-860b-4d0a-9a8d-5aa08fd1b09b)

Attempted: fcppt

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0
shrinking /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib/libfcppt_options.so.2.9
shrinking /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib/libfcppt_log.so.2.9
shrinking /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib/libfcppt_core.so.2.9
shrinking /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib/libfcppt_filesystem.so.2.9
shrinking /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib/libfcppt_system.so.2.9
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0/lib
patching script interpreter paths in /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0
checking for references to /build in /nix/store/3sjxan4v5j8xg4h414d9swgvny35biki-fcppt-2.9.0...
```
