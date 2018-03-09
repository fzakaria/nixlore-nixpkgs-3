From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpp-gsl: treat sign-conversion as warning
Date: Fri, 09 Mar 2018 14:19:23 +0000
Message-ID: <36630.c371824634@nixpkgs.nixlore.dev>
In-Reply-To: <36630@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630#issuecomment-371824634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36630&attempt_id=1763288b-a78a-46ef-8cff-25800e7043a4)

Partial log (click to expand)
```
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/gsl_byte
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/gsl_util
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/multi_span
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/pointers
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/span
-- Installing: /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06/include/gsl/string_span
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06
/nix/store/9pr7sgypyhglxl497ssssbh6za6zymm2-GSL-unstable-2018-03-06
```
