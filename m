From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Socket: 2.020 -> 2.027
Date: Thu, 08 Mar 2018 21:40:21 +0000
Message-ID: <36379.c371633647@nixpkgs.nixlore.dev>
In-Reply-To: <36379@nixpkgs.nixlore.dev>
References: <36379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36379#issuecomment-371633647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36379&attempt_id=a7298039-07b6-40b9-9766-44afd134fa5d)

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/8clm3pmmjp8v48dcpj3h9xcwlyf38n4p-perl-Socket-2.027/share/man/man3 to /nix/store/bs8nxmsnab29yp30d47aan29d62nds5l-perl-Socket-2.027-devdoc/share/man/man3
Removing empty /nix/store/8clm3pmmjp8v48dcpj3h9xcwlyf38n4p-perl-Socket-2.027/share/man/ and (possibly) its parents
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8clm3pmmjp8v48dcpj3h9xcwlyf38n4p-perl-Socket-2.027/lib
patching script interpreter paths in /nix/store/8clm3pmmjp8v48dcpj3h9xcwlyf38n4p-perl-Socket-2.027
gzipping man pages under /nix/store/bs8nxmsnab29yp30d47aan29d62nds5l-perl-Socket-2.027-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bs8nxmsnab29yp30d47aan29d62nds5l-perl-Socket-2.027-devdoc
/nix/store/8clm3pmmjp8v48dcpj3h9xcwlyf38n4p-perl-Socket-2.027
```
