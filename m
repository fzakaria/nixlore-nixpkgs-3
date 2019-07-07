From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds started failing on Hydra's new hash-named x86 machines
Date: Sun, 07 Jul 2019 06:20:09 +0000
Message-ID: <64126.c508974660@nixpkgs.nixlore.dev>
In-Reply-To: <64126@nixpkgs.nixlore.dev>
References: <64126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64126#issuecomment-508974660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, another problem, likely related and much worse &ndash; those machines quite often end an x86_64-linux build with:
```
checking for references to /build/ in /nix/store/gwawakcjhr48xgf04dhc16fkhw4xdnng-automake-1.15...
invalid ownership on file '/nix/store/gwawakcjhr48xgf04dhc16fkhw4xdnng-automake-1.15/bin/aclocal-1.15'
```
Again, I could never reproduce these.

/cc @NixOS/rfc-steering-committee  _I don't really have an idea about whom to ping, but some of them certainly should know about those new Hydra machines._
