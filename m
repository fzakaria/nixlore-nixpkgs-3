From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.104
Date: Sun, 21 Oct 2018 07:03:09 +0000
Message-ID: <48520.c431644385@nixpkgs.nixlore.dev>
In-Reply-To: <48520@nixpkgs.nixlore.dev>
References: <48520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48520#issuecomment-431644385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48520&attempt_id=7ad78e72-112f-43ad-bc01-c65e8de03a35)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/bin/tdspool
shrinking /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/lib/libsybdb.so.5.1.0
shrinking /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/lib/libct.so.4.0.0
gzipping man pages under /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/lib  /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/bin
patching script interpreter paths in /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104
/nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104...
/nix/store/jr3137w5hrkd719vvq0cpi7r3jwi18by-freetds-1.00.104
```
