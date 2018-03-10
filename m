From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.mongolite: fix build
Date: Sat, 10 Mar 2018 09:06:24 +0000
Message-ID: <36724.c372015295@nixpkgs.nixlore.dev>
In-Reply-To: <36724@nixpkgs.nixlore.dev>
References: <36724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36724#issuecomment-372015295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36724&attempt_id=ec26619f-7848-4162-8a8c-8429ae53f2b5)

Partial log (click to expand)
```
** preparing package for lazy loading
** help
*** installing help indices
** building package indices
** testing if installed package can be loaded
* DONE (mongolite)
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bsi7nq7459d24px7z3ns9h6112d4xdwh-r-mongolite-1.5
/nix/store/bsi7nq7459d24px7z3ns9h6112d4xdwh-r-mongolite-1.5
```
