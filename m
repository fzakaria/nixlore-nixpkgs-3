From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc5 -> 1.0.0-rc6
Date: Fri, 23 Nov 2018 11:07:03 +0000
Message-ID: <50942.c441213257@nixpkgs.nixlore.dev>
In-Reply-To: <50942@nixpkgs.nixlore.dev>
References: <50942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50942#issuecomment-441213257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50942&attempt_id=8e660707-86c1-4dd7-afdd-a60f9258efef)

Attempted: runc

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s2crg8psrvmy9hdr797f22hf87ymf8r-runc-1.0.0-rc6/bin
patching script interpreter paths in /nix/store/9s2crg8psrvmy9hdr797f22hf87ymf8r-runc-1.0.0-rc6
checking for references to /build in /nix/store/9s2crg8psrvmy9hdr797f22hf87ymf8r-runc-1.0.0-rc6...
shrinking RPATHs of ELF executables and libraries in /nix/store/6vy6mpzjq0q0zz7afd1rn38n7m7ymgb1-runc-1.0.0-rc6-man
gzipping man pages under /nix/store/6vy6mpzjq0q0zz7afd1rn38n7m7ymgb1-runc-1.0.0-rc6-man/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6vy6mpzjq0q0zz7afd1rn38n7m7ymgb1-runc-1.0.0-rc6-man
checking for references to /build in /nix/store/6vy6mpzjq0q0zz7afd1rn38n7m7ymgb1-runc-1.0.0-rc6-man...
/nix/store/9s2crg8psrvmy9hdr797f22hf87ymf8r-runc-1.0.0-rc6
```
