From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.004 -> 4.006
Date: Sun, 18 Nov 2018 08:38:35 +0000
Message-ID: <50554.c439676559@nixpkgs.nixlore.dev>
In-Reply-To: <50554@nixpkgs.nixlore.dev>
References: <50554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50554#issuecomment-439676559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50554&attempt_id=ec0ab2ca-6b61-4d87-a123-0d6cdb3a0c34)

Attempted: verilator

Partial log (click to expand)
```

post-installation fixup
gzipping man pages under /nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006/bin
patching script interpreter paths in /nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006
/nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0/bin/perl"
/nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0/bin/perl"
/nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0/bin/perl"
/nix/store/kh3ijmbxpln6cmchy0hrd15gqwp211zv-verilator-4.006
```
