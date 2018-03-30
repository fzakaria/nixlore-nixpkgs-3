From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatling: 0.13 -> 0.15
Date: Fri, 30 Mar 2018 02:26:21 +0000
Message-ID: <38095.c377427775@nixpkgs.nixlore.dev>
In-Reply-To: <38095@nixpkgs.nixlore.dev>
References: <38095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38095#issuecomment-377427775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38095&attempt_id=29e090c3-cad9-4deb-8c48-f2f0a73f2377)

Attempted: gatling

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15
shrinking /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15/bin/gatling
shrinking /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15/bin/dl
shrinking /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15/bin/getlinks
gzipping man pages under /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15/bin
patching script interpreter paths in /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15
checking for references to /build in /nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15...
/nix/store/l781ikxl4sjd90dkwylgyvyz53lyn5vm-gatling-0.15
```
