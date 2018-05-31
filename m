From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 19:18:58 +0000
Message-ID: <41326.c393646785@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393646785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41326&attempt_id=5588857f-fa60-40eb-a596-e10220d8fb2c)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/bin/free
shrinking /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/bin/ps
shrinking /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/lib/libprocps.so.6.0.0
gzipping man pages under /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/lib  /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/bin  /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/sbin
patching script interpreter paths in /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12
checking for references to /build in /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12...
moving /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/sbin/* to /nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12/bin
/nix/store/bygh9w67wqbphy88rs0bkr0bbb0wi90k-procps-3.3.12
```
