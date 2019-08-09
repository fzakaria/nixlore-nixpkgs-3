From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: use qt5's mkDerivation
Date: Fri, 09 Aug 2019 10:21:18 +0000
Message-ID: <66324.c519867076@nixpkgs.nixlore.dev>
In-Reply-To: <66324@nixpkgs.nixlore.dev>
References: <66324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66324#issuecomment-519867076
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tried a nix-review and while it compiles, it seems stuck on start:
> 
> ```
> (ins)[nix-shell:~/.cache/nix-review/pr-66324]$ ./results/notepadqq/bin/notepadqq 
> libpng warning: iCCP: known incorrect sRGB profile
> libpng warning: iCCP: known incorrect sRGB profile
> ```
> 
> then nothing happens

I also get that warning on startup, it also complains about some missing icons, but then runs just fine.
