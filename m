From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.28.1 -> 3.0
Date: Mon, 19 Nov 2018 19:17:09 +0000
Message-ID: <50760.c440009561@nixpkgs.nixlore.dev>
In-Reply-To: <50760@nixpkgs.nixlore.dev>
References: <50760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50760#issuecomment-440009561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50760&attempt_id=aaae29c7-7c71-457c-b906-6da97472ec25)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/f3gaqh3smg47f5vg9f9ls98f65qcp4qj-feh-3.0/share': Directory not empty
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3gaqh3smg47f5vg9f9ls98f65qcp4qj-feh-3.0/bin
patching script interpreter paths in /nix/store/f3gaqh3smg47f5vg9f9ls98f65qcp4qj-feh-3.0
gzipping man pages under /nix/store/6fl1kz3871g957nd2lwhvskr9b4rj5c1-feh-3.0-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6fl1kz3871g957nd2lwhvskr9b4rj5c1-feh-3.0-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1spyycjnj316h30a8v0m797d895gwbr2-feh-3.0-doc
/nix/store/f3gaqh3smg47f5vg9f9ls98f65qcp4qj-feh-3.0
```
