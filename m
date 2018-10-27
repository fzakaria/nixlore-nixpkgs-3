From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullmailer: 2.1 -> 2.2
Date: Sat, 27 Oct 2018 06:33:32 +0000
Message-ID: <49219.c433595752@nixpkgs.nixlore.dev>
In-Reply-To: <49219@nixpkgs.nixlore.dev>
References: <49219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49219#issuecomment-433595752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49219&attempt_id=a897a9ac-6711-4ac7-89bb-91c449d24125)

Attempted: nullmailer

Partial log (click to expand)
```
chmod 600 /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/var/spool/nullmailer/trigger
make[2]: Leaving directory '/private/tmp/nix-build-nullmailer-2.2.drv-0/nullmailer-2.2'
make[1]: Leaving directory '/private/tmp/nix-build-nullmailer-2.2.drv-0/nullmailer-2.2'
post-installation fixup
gzipping man pages under /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/libexec  /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/bin  /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/sbin
patching script interpreter paths in /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2
moving /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/sbin/* to /nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2/bin
/nix/store/fb9wg48ccygvwr5fv88dj6r5i1wkkrgq-nullmailer-2.2
```
