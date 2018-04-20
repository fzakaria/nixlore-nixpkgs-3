From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.2.1 -> 2.2.2
Date: Fri, 20 Apr 2018 13:44:22 +0000
Message-ID: <39245.c383100387@nixpkgs.nixlore.dev>
In-Reply-To: <39245@nixpkgs.nixlore.dev>
References: <39245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39245#issuecomment-383100387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39245&attempt_id=eb69e75b-3964-44eb-a590-ee97909d7aa8)

Attempted: gmic

Partial log (click to expand)
```
strip gmic
installing
'gmic' -> '/nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2/bin/gmic'
'../man/gmic.1.gz' -> '/nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2/share/man/man1/gmic.1.gz'
post-installation fixup
gzipping man pages under /nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2/bin
patching script interpreter paths in /nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2
/nix/store/0synnlhyi68n1ljv5shchx8ndywb28d6-gmic-2.2.2
```
