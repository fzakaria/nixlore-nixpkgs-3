From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.97
Date: Fri, 07 Sep 2018 05:58:02 +0000
Message-ID: <46284.c419331660@nixpkgs.nixlore.dev>
In-Reply-To: <46284@nixpkgs.nixlore.dev>
References: <46284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46284#issuecomment-419331660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46284&attempt_id=a0860760-1218-4b6f-8d58-10e3bd65ab10)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/bin/tdspool
shrinking /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/lib/libsybdb.so.5.1.0
shrinking /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/lib/libct.so.4.0.0
gzipping man pages under /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/lib  /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/bin
patching script interpreter paths in /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97
/nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97...
/nix/store/ih9m303g6qyhj3w6mjzc057c8504szs8-freetds-1.00.97
```
