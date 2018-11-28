From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: Ghc 8.4.4 default 18.09
Date: Wed, 28 Nov 2018 08:08:59 +0000
Message-ID: <51156.c442356224@nixpkgs.nixlore.dev>
In-Reply-To: <51156@nixpkgs.nixlore.dev>
References: <51156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51156#issuecomment-442356224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51156&attempt_id=85abd334-64ff-443c-9c8c-26fede7ae8e2)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ifvb61fh8wdgrfjnwi7c7clmsld570i-hnix-0.5.2/lib  /nix/store/4ifvb61fh8wdgrfjnwi7c7clmsld570i-hnix-0.5.2/bin
patching script interpreter paths in /nix/store/4ifvb61fh8wdgrfjnwi7c7clmsld570i-hnix-0.5.2
checking for references to /build in /nix/store/4ifvb61fh8wdgrfjnwi7c7clmsld570i-hnix-0.5.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/3m1sba7y3asvrbn81dmbk13qa9jdbqcq-hnix-0.5.2-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3m1sba7y3asvrbn81dmbk13qa9jdbqcq-hnix-0.5.2-doc
checking for references to /build in /nix/store/3m1sba7y3asvrbn81dmbk13qa9jdbqcq-hnix-0.5.2-doc...
/nix/store/4ifvb61fh8wdgrfjnwi7c7clmsld570i-hnix-0.5.2
```
