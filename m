From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 1.0.4 -> 1.0.5
Date: Thu, 09 Aug 2018 00:25:14 +0000
Message-ID: <44782.c411597010@nixpkgs.nixlore.dev>
In-Reply-To: <44782@nixpkgs.nixlore.dev>
References: <44782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44782#issuecomment-411597010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44782&attempt_id=6f92e713-85db-4e19-a1c9-a8bd68b34a5c)

Attempted: fribidi

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/blxmj06xcabllws1f84k4qvw14s1h3s0-fribidi-1.0.5/lib  /nix/store/blxmj06xcabllws1f84k4qvw14s1h3s0-fribidi-1.0.5/bin 
/nix/store/blxmj06xcabllws1f84k4qvw14s1h3s0-fribidi-1.0.5
patching script interpreter paths in /nix/store/blxmj06xcabllws1f84k4qvw14s1h3s0-fribidi-1.0.5
checking for references to /tmp/nix-build-fribidi-1.0.5.drv-0 in /nix/store/blxmj06xcabllws1f84k4qvw14s1h3s0-fribidi-1.0.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/70nlckjq8wmdax9fix4j4m15im5g8dh8-fribidi-1.0.5-devdoc
gzipping man pages under /nix/store/70nlckjq8wmdax9fix4j4m15im5g8dh8-fribidi-1.0.5-devdoc/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/70nlckjq8wmdax9fix4j4m15im5g8dh8-fribidi-1.0.5-devdoc
checking for references to /tmp/nix-build-fribidi-1.0.5.drv-0 in /nix/store/70nlckjq8wmdax9fix4j4m15im5g8dh8-fribidi-1.0.5-devdoc...
```
