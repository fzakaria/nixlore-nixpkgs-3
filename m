From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.zfc: enable for Coq 8.8
Date: Fri, 02 Nov 2018 10:10:43 +0000
Message-ID: <49635.c435331532@nixpkgs.nixlore.dev>
In-Reply-To: <49635@nixpkgs.nixlore.dev>
References: <49635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49635#issuecomment-435331532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49635&attempt_id=5d8b373b-b67f-4333-bf19-30391e2e2f44)

Attempted: coqPackages.contribs.zfc

Partial log (click to expand)
```
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jb12m9qhcnqif6kb60zv8c4czgyxqcsq-coq8.8-zfc-v8.5.0-5-gbba3259
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jb12m9qhcnqif6kb60zv8c4czgyxqcsq-coq8.8-zfc-v8.5.0-5-gbba3259/lib
patching script interpreter paths in /nix/store/jb12m9qhcnqif6kb60zv8c4czgyxqcsq-coq8.8-zfc-v8.5.0-5-gbba3259
checking for references to /build in /nix/store/jb12m9qhcnqif6kb60zv8c4czgyxqcsq-coq8.8-zfc-v8.5.0-5-gbba3259...
/nix/store/jb12m9qhcnqif6kb60zv8c4czgyxqcsq-coq8.8-zfc-v8.5.0-5-gbba3259
```
