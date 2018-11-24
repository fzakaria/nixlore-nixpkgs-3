From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.3 -> 2.3.4, dovecot_pigeonhole: 0.5.3 -> 0.5.4
Date: Sat, 24 Nov 2018 16:34:52 +0000
Message-ID: <50986.c441379579@nixpkgs.nixlore.dev>
In-Reply-To: <50986@nixpkgs.nixlore.dev>
References: <50986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50986#issuecomment-441379579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50986&attempt_id=63afe94e-527f-4911-b40b-530046e6926c)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/bin/doveadm
shrinking /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/sbin/dovecot
gzipping man pages under /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/lib  /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/libexec  /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/bin  /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/sbin
patching script interpreter paths in /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4
/nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4...
moving /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/sbin/* to /nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4/bin
/nix/store/0iv0wbf02hx1ln8ilqxvchk4c905giw3-dovecot-2.3.4
```
