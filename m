From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdfind: 1.3.5 -> 1.4.1
Date: Sun, 18 Nov 2018 09:12:02 +0000
Message-ID: <50564.c439678245@nixpkgs.nixlore.dev>
In-Reply-To: <50564@nixpkgs.nixlore.dev>
References: <50564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50564#issuecomment-439678245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50564&attempt_id=2712eec3-ad59-4190-9918-e39026886b80)

Attempted: rdfind

Partial log (click to expand)
```
  /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c rdfind '/nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1/bin'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1/share/man/man1'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 rdfind.1 '/nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-rdfind-1.4.1.drv-0/rdfind-1.4.1'
post-installation fixup
gzipping man pages under /nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1/bin
patching script interpreter paths in /nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1
/nix/store/f9x27x1sssb0dnpck9z7sr9ss40mwiyk-rdfind-1.4.1
```
