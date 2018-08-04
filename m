From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse : unstable-2018-02-20 -> 0.1.103
Date: Sat, 04 Aug 2018 21:33:47 +0000
Message-ID: <44450.c410478980@nixpkgs.nixlore.dev>
In-Reply-To: <44450@nixpkgs.nixlore.dev>
References: <44450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44450#issuecomment-410478980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44450&attempt_id=ae5afb28-a7d3-4a87-99ba-5d1c4941488c)

Attempted: squashfuse

Partial log (click to expand)
```
shrinking /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/bin/squashfuse_ll
shrinking /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/bin/squashfuse
shrinking /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/lib/libfuseprivate.so.0.0.0
shrinking /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/lib/libsquashfuse.so.0.0.0
gzipping man pages under /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/lib  /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103/bin
patching script interpreter paths in /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103
checking for references to /build in /nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103...
/nix/store/03ifz7wx7rbzdi0wawqhddaiglgp0kk2-squashfuse-0.1.103
```
