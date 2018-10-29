From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:40:54 +0000
Message-ID: <49416.c434071318@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434071318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=f245a9bb-82e3-43c1-8c8f-c17ae6f06ebf)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/htmex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/htmex.sh'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/httex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/httex.sh'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/httexi' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/httexi.sh'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/htxelatex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/htxelatex.sh'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/htxetex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/htxetex.sh'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/mk4ht' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/mk4ht.pl'
'/nix/store/k2jivifb7pm8jx4yyf9lwppc3pgfc2ji-texlive-combined-full-2018/bin/xhlatex' -> '/nix/store/nbg2myaf5z7qzmvqiiw3zf2wxbml533w-texlive-tex4ht-2018/scripts/tex4ht/xhlatex.sh'
Testing restricted mode for {,r}epstopdf
builder for '/nix/store/0k2l8np8m5fk7dn8lyfcccfg6gw5c312-texlive-combined-full-2018.drv' failed with exit code 1
error: build of '/nix/store/0k2l8np8m5fk7dn8lyfcccfg6gw5c312-texlive-combined-full-2018.drv' failed
```
