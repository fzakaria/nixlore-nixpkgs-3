From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 16:04:30 +0000
Message-ID: <38000.c376941874@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376941874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=3cdcac55-6f8c-4ed7-9c47-5693f932732d)

Attempted: dovecot, dovecot_pigeonhole

The following builds were skipped because they don't evaluate on aarch64-linux: dovecotWithPgSQL

Partial log (click to expand)
```
make[3]: *** [Makefile:838: managesieve-main.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/dovecot-2.3-pigeonhole-0.5.0.1/src/managesieve'
make[2]: *** [Makefile:428: all-recursive] Error 1
make[2]: Leaving directory '/build/dovecot-2.3-pigeonhole-0.5.0.1/src'
make[1]: *** [Makefile:743: all-recursive] Error 1
make[1]: Leaving directory '/build/dovecot-2.3-pigeonhole-0.5.0.1'
make: *** [Makefile:602: all] Error 2
builder for '/nix/store/052rcarv50rlg4a95si2ia4fqn4xmjx7-dovecot-pigeonhole-0.5.0.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/052rcarv50rlg4a95si2ia4fqn4xmjx7-dovecot-pigeonhole-0.5.0.1.drv' failed
```
