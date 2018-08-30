From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.924 -> 3.926
Date: Thu, 30 Aug 2018 17:32:38 +0000
Message-ID: <45797.c417402857@nixpkgs.nixlore.dev>
In-Reply-To: <45797@nixpkgs.nixlore.dev>
References: <45797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45797#issuecomment-417402857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45797&attempt_id=9220ab00-b496-4942-9e03-831d77e28d5b)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/bin/verilator_bin
gzipping man pages under /nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/bin
patching script interpreter paths in /nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926
/nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926...
/nix/store/rdwl6gnkmm2gvh5y004qg97wi18vk550-verilator-3.926
```
