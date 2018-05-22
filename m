From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 22 May 2018 07:08:34 +0000
Message-ID: <35482.c390885729@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-390885729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=c68bfa9d-751e-448b-9413-71bedd3b756c)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a
shrinking /nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a/bin/rrootage
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a
checking for references to /build in /nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a...
/nix/store/qgmkv0rx49khjm00nrnbfrx51jzngrc4-bulletml-0.0.6
/nix/store/hn85bav1mn2fhqvz6zdzn2x7dfwy66ab-rrootage-0.23a
```
