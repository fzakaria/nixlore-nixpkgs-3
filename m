From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.0.1 -> 8.1
Date: Wed, 31 Jan 2018 23:08:22 +0000
Message-ID: <34471.r93118177@nixpkgs.nixlore.dev>
In-Reply-To: <34471@nixpkgs.nixlore.dev>
References: <34471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34471#pullrequestreview-93118177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34471)

Partial log (click to expand)
```
shrinking /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/bin/gdbserver
shrinking /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/bin/gdb
shrinking /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/lib/libinproctrace.so
gzipping man pages under /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/lib  /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/bin 
patching script interpreter paths in /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1
/nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gdb-8.1.drv-0 in /nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1...
/nix/store/cm32g53q9240fcw188fpq5r0aqx7g4k9-gdb-8.1
```
