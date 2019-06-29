From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.xkbcommon template haskell phase is failing
Date: Sat, 29 Jun 2019 22:04:44 +0000
Message-ID: <63933.c506990412@nixpkgs.nixlore.dev>
In-Reply-To: <63933@nixpkgs.nixlore.dev>
References: <63933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63933#issuecomment-506990412
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i try to open up a nix-shell for xkb common using shellFor, I get:
```
[nix-shell:~/Projects/waymonad/hsroots/haskell-xkbcommon]$ cpp "#include<linux/input.h>"
cpp: error: #include<linux/input.h>: No such file or directory
```
