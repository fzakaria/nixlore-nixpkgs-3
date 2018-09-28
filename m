From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.generic-lens: dontCheck
Date: Fri, 28 Sep 2018 08:49:32 +0000
Message-ID: <47424.c425368034@nixpkgs.nixlore.dev>
In-Reply-To: <47424@nixpkgs.nixlore.dev>
References: <47424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47424#issuecomment-425368034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47424&attempt_id=c9dc3560-f78f-43cd-bec7-138692503630)

Attempted: haskellPackages.generic-lens

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh6ikpc2v1yqxgxz8ajwrsys5vlpdw42-generic-lens-1.0.0.2/lib
patching script interpreter paths in /nix/store/bh6ikpc2v1yqxgxz8ajwrsys5vlpdw42-generic-lens-1.0.0.2
checking for references to /build in /nix/store/bh6ikpc2v1yqxgxz8ajwrsys5vlpdw42-generic-lens-1.0.0.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/i5iksfmhdjk069b3g660bbqipjjb7328-generic-lens-1.0.0.2-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i5iksfmhdjk069b3g660bbqipjjb7328-generic-lens-1.0.0.2-doc
checking for references to /build in /nix/store/i5iksfmhdjk069b3g660bbqipjjb7328-generic-lens-1.0.0.2-doc...
/nix/store/bh6ikpc2v1yqxgxz8ajwrsys5vlpdw42-generic-lens-1.0.0.2
```
