From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cherry-pick pgmanage-10.3.0 on release-18.03
Date: Sun, 24 Jun 2018 20:34:57 +0000
Message-ID: <42427.c399785661@nixpkgs.nixlore.dev>
In-Reply-To: <42427@nixpkgs.nixlore.dev>
References: <42427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42427#issuecomment-399785661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42427&attempt_id=bd120cc3-3a3f-4135-9e48-7a1ee13e66e1)

Attempted: pgmanage

Partial log (click to expand)
```
install man/man1/pgmanage.1 //nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0/share/man/man1/pgmanage.1

Installation Successful
post-installation fixup
gzipping man pages under /nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0/share/man/
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0/sbin
patching script interpreter paths in /nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0
moving /nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0/sbin/* to /nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0/bin
/nix/store/b3z2m997i326v8471ibfp865wpmjnspw-pgmanage-10.3.0
```
