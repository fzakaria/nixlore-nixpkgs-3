From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: 1.4.3 -> 1.4.4
Date: Tue, 23 Oct 2018 22:28:50 +0000
Message-ID: <48925.c432444908@nixpkgs.nixlore.dev>
In-Reply-To: <48925@nixpkgs.nixlore.dev>
References: <48925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48925#issuecomment-432444908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48925&attempt_id=5fe48dcf-4e0f-4faa-84ab-ffc47d623f19)

Attempted: pg_repack

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-pg_repack-1.4.4.drv-0/source/lib'
make[1]: Entering directory '/private/tmp/nix-build-pg_repack-1.4.4.drv-0/source/regress'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/private/tmp/nix-build-pg_repack-1.4.4.drv-0/source/regress'
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2mmip2wdjdhhf4hl1wig11avjc5rr84-pg_repack-1.4.4/lib  /nix/store/s2mmip2wdjdhhf4hl1wig11avjc5rr84-pg_repack-1.4.4/bin
patching script interpreter paths in /nix/store/s2mmip2wdjdhhf4hl1wig11avjc5rr84-pg_repack-1.4.4
/nix/store/s2mmip2wdjdhhf4hl1wig11avjc5rr84-pg_repack-1.4.4
```
