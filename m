From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.29 -> 0.30
Date: Mon, 13 Aug 2018 22:52:20 +0000
Message-ID: <44742.c412692161@nixpkgs.nixlore.dev>
In-Reply-To: <44742@nixpkgs.nixlore.dev>
References: <44742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44742#issuecomment-412692161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44742&attempt_id=3145024c-6698-4b09-9d19-66e73606a8f5)

Attempted: lsscsi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lsscsi-030r154'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30
shrinking /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30/bin/lsscsi
gzipping man pages under /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30/bin
patching script interpreter paths in /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30
checking for references to /build in /nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30...
/nix/store/aigqhqd59jvri60wr9hibdgdzp69ijyn-lsscsi-0.30
```
