From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.6 -> 4.9.7
Date: Wed, 30 May 2018 00:02:50 +0000
Message-ID: <41236.c392987612@nixpkgs.nixlore.dev>
In-Reply-To: <41236@nixpkgs.nixlore.dev>
References: <41236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41236#issuecomment-392987612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41236&attempt_id=fae57625-ecf5-4ef6-94b6-d95d980bbd9e)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdg3hz58kdakygb1qigw2x1kh1gk5z4n-uftp-4.9.7/bin
patching script interpreter paths in /nix/store/xdg3hz58kdakygb1qigw2x1kh1gk5z4n-uftp-4.9.7
checking for references to /build in /nix/store/xdg3hz58kdakygb1qigw2x1kh1gk5z4n-uftp-4.9.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/0ph6v81akiydr5n8z9bx4d5vmvd4lr85-uftp-4.9.7-man
gzipping man pages under /nix/store/0ph6v81akiydr5n8z9bx4d5vmvd4lr85-uftp-4.9.7-man/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ph6v81akiydr5n8z9bx4d5vmvd4lr85-uftp-4.9.7-man
checking for references to /build in /nix/store/0ph6v81akiydr5n8z9bx4d5vmvd4lr85-uftp-4.9.7-man...
/nix/store/xdg3hz58kdakygb1qigw2x1kh1gk5z4n-uftp-4.9.7
```
