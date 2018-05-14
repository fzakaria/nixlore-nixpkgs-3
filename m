From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libite: 2.0.1 -> 2.0.2
Date: Mon, 14 May 2018 09:21:42 +0000
Message-ID: <40484.c388752541@nixpkgs.nixlore.dev>
In-Reply-To: <40484@nixpkgs.nixlore.dev>
References: <40484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40484#issuecomment-388752541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40484&attempt_id=3aab4f03-1d1f-4fea-978d-11f97b05bc85)

Attempted: libite

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2
shrinking /nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2/lib/libite.so.5.0.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2/lib
patching script interpreter paths in /nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2
checking for references to /build in /nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2...
/nix/store/1jzg3nw1nzcjf8cxcqmj01m4x27wy3jh-libite-2.0.2
```
