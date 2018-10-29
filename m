From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:50:56 +0000
Message-ID: <49416.c434074721@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434074721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=8b7edcf9-dfb7-4fec-aa65-93cf85249b51)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
'/nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/htxelatex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/htxelatex.sh'
'/nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/htxetex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/htxetex.sh'
'/nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/mk4ht' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/mk4ht.pl'
'/nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/xhlatex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/xhlatex.sh'
Testing restricted mode for {,r}epstopdf
/nix/store/3h4j4qk4996cch5xsxldng4r6a5i4cwb-stdenv-linux/setup: /nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/epstopdf: /usr/bin/env: bad interpreter: No such file or directory
foo
/nix/store/3h4j4qk4996cch5xsxldng4r6a5i4cwb-stdenv-linux/setup: /nix/store/pxpqkj5ww1zw04kcpk525dbpr46cx0yg-texlive-combined-full-2018/bin/repstopdf: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/xp319mg8rwjssrxygna21cp9dn6xljln-texlive-combined-full-2018.drv' failed with exit code 1
error: build of '/nix/store/xp319mg8rwjssrxygna21cp9dn6xljln-texlive-combined-full-2018.drv' failed
```
