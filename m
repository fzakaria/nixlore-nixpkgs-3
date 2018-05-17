From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r7 -> 26r10
Date: Thu, 17 May 2018 11:13:38 +0000
Message-ID: <40655.c389831235@nixpkgs.nixlore.dev>
In-Reply-To: <40655@nixpkgs.nixlore.dev>
References: <40655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40655#issuecomment-389831235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40655&attempt_id=0521f3af-5ca7-4fbd-b5e3-7686bb98773a)

Attempted: nauty

Partial log (click to expand)
```
shrinking /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin/converseg
shrinking /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin/genspecialg
shrinking /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin/genbgL
shrinking /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin/shortg
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin
patching script interpreter paths in /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10
/nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10/bin/configure: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10...
/nix/store/x2gv5bm62d84lglg3p3ngahm89hrwcr5-nauty-26r10
```
