From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.002 -> 4.004
Date: Sun, 14 Oct 2018 01:27:09 +0000
Message-ID: <48356.c429588690@nixpkgs.nixlore.dev>
In-Reply-To: <48356@nixpkgs.nixlore.dev>
References: <48356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48356#issuecomment-429588690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48356&attempt_id=263173fa-13ca-43de-89e3-eb9919525064)

Attempted: verilator

Partial log (click to expand)
```

post-installation fixup
gzipping man pages under /nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004/bin
patching script interpreter paths in /nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004
/nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/lixx3v5fqmd8ynaqq80m1cdahsn8rz7q-verilator-4.004
```
