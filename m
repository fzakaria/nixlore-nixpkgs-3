From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Fri, 08 Jun 2018 18:44:31 +0000
Message-ID: <41375.c395853022@nixpkgs.nixlore.dev>
In-Reply-To: <41375@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#issuecomment-395853022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41375&attempt_id=a10c8bcc-7a5f-44a7-acaa-c548eaaec1f3)

Attempted: mosh, libutempter

Partial log (click to expand)
```
shrinking /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2/bin/mosh-client
shrinking /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2/bin/mosh-server
gzipping man pages under /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2
/nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2
/nix/store/4y0xkhxqp2g8x390d4xjdqrd75p9xa4k-libutempter-1.1.6
/nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/bfn20yq7cqcy8cfl33rj2a1j6ri5myc9-mosh-1.3.2...
```
