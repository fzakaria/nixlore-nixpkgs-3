From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabextract: 1.7 -> 1.9
Date: Sat, 10 Nov 2018 17:41:59 +0000
Message-ID: <50197.c437601826@nixpkgs.nixlore.dev>
In-Reply-To: <50197@nixpkgs.nixlore.dev>
References: <50197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50197#issuecomment-437601826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50197&attempt_id=60920dd3-b922-4a73-ba99-77808f43ed8e)

Attempted: cabextract

Partial log (click to expand)
```
  /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c cabextract '/nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9/bin'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9/share/man/man1'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 doc/cabextract.1 '/nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-cabextract-1.9.drv-0/cabextract-1.9'
post-installation fixup
gzipping man pages under /nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9/bin
patching script interpreter paths in /nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9
/nix/store/zvhivqyhz21mha5lc7pw0af7lj4vjlpq-cabextract-1.9
```
