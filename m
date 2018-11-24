From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.3 -> 2.3.4, dovecot_pigeonhole: 0.5.3 -> 0.5.4
Date: Sat, 24 Nov 2018 16:31:20 +0000
Message-ID: <50986.c441379361@nixpkgs.nixlore.dev>
In-Reply-To: <50986@nixpkgs.nixlore.dev>
References: <50986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50986#issuecomment-441379361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50986&attempt_id=c0a739c9-172e-4938-b555-9d0d4af07ba1)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/bin/doveadm
shrinking /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/bin/doveconf
gzipping man pages under /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/lib  /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/libexec  /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/bin  /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/sbin
patching script interpreter paths in /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4
/nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4...
moving /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/sbin/* to /nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4/bin
/nix/store/0hcq46483l7pal7cmz5bd9gfq2zn677a-dovecot-2.3.4
```
