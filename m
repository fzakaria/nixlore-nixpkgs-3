From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figlet: simplify, enable tests, fix for cross and musl
Date: Fri, 09 Feb 2018 19:27:18 +0000
Message-ID: <34776.c364536058@nixpkgs.nixlore.dev>
In-Reply-To: <34776@nixpkgs.nixlore.dev>
References: <34776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34776#issuecomment-364536058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34776&attempt_id=9f81b5c1-b374-4686-a002-22a378b8140d)

Partial log (click to expand)
```
cp fonts/*.flc /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/share/figlet
post-installation fixup
moving /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/man to /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/share/man
gzipping man pages under /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/bin
patching script interpreter paths in /nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5
/nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/bin/figlist: interpreter directive changed from "/bin/sh -" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh -"
/nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5/bin/showfigfonts: interpreter directive changed from "/bin/sh -" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh -"
/nix/store/v4gvrmy3h1gcczsp0w498nl9jbsap8ra-figlet-2.2.5
```
