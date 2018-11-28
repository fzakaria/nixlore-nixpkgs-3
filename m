From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 05:43:37 +0000
Message-ID: <51163.c442327271@nixpkgs.nixlore.dev>
In-Reply-To: <51163@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#issuecomment-442327271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51163&attempt_id=bb7c88fe-297b-4f8a-a34f-262993463103)

Attempted: aminal

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin
shrinking /nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin/bin/aminal
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin/bin
patching script interpreter paths in /nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin
checking for references to /build in /nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/j13ldjm5fi8vliawpi7q2443s73r5li0-aminal-0.7.4-bin
```
