From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cassandra version bumps
Date: Tue, 07 Aug 2018 16:14:26 +0000
Message-ID: <44615.c411113883@nixpkgs.nixlore.dev>
In-Reply-To: <44615@nixpkgs.nixlore.dev>
References: <44615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44615#issuecomment-411113883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44615&attempt_id=c5ca374e-712b-4f07-83ac-819394be1747)

Attempted: cassandra_3_0, cassandra_3_11, cassandra_2_1, cassandra_2_2

Partial log (click to expand)
```
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3/tools/bin/.sstablemetadata-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3/tools/bin/sstablesplit: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3/tools/bin/.cassandra-stress-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3/tools/bin/sstablerepairedset: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3/tools/bin/sstableexpiredblockers: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3...
/nix/store/wyvjb824njark9cb0d2dx95zyra02vkh-cassandra-3.0.17
/nix/store/yzb2q1yqdx97k30ds37k40w96y5qj95g-cassandra-3.11.3
/nix/store/fc1vfs0p5js27byqisbccg497vymygg7-cassandra-2.1.20
/nix/store/3p4pbqxsl9frxmd8dqvcz5jixhbfaw40-cassandra-2.2.13
```
