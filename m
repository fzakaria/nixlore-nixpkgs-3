From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslogs: use python3Packages
Date: Fri, 03 Aug 2018 18:06:37 +0000
Message-ID: <44420.c410332749@nixpkgs.nixlore.dev>
In-Reply-To: <44420@nixpkgs.nixlore.dev>
References: <44420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44420#issuecomment-410332749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44420&attempt_id=bbaa2653-af59-4559-a871-277d6fb58500)

Attempted: awslogs

Partial log (click to expand)
```
Successfully installed awslogs-0.10.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10/lib  /nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10/bin
patching script interpreter paths in /nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10
checking for references to /build in /nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10...
wrapping `/nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10/bin/awslogs'...
/nix/store/dpcsz4xagp8mhyzabw2qjjd6afx05xgw-awslogs-0.10
```
