From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.004 -> 4.006
Date: Sun, 18 Nov 2018 08:31:12 +0000
Message-ID: <50554.c439676152@nixpkgs.nixlore.dev>
In-Reply-To: <50554@nixpkgs.nixlore.dev>
References: <50554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50554#issuecomment-439676152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50554&attempt_id=f39e46fe-e1a5-4793-8bb1-0105191710ed)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/bin/verilator_bin
gzipping man pages under /nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/bin
patching script interpreter paths in /nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006
/nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006...
/nix/store/ah7q4shxvwnmyk9494cvy92a9krzaj5m-verilator-4.006
```
