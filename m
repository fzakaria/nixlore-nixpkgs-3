From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Uclibc 18.03
Date: Thu, 10 May 2018 04:51:51 +0000
Message-ID: <40269.c387951404@nixpkgs.nixlore.dev>
In-Reply-To: <40269@nixpkgs.nixlore.dev>
References: <40269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40269#issuecomment-387951404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40269&attempt_id=fd2ca88b-a865-4d0d-9701-5323785f33fe)

Attempted: uclibc, xbursttools

Partial log (click to expand)
```
shrinking /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26/bin/xbboot
shrinking /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26/bin/jzboot
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26/bin
mipsel-unknown-linux-uclibc-strip is /nix/store/7sa07wxqmlmbia14vq2zbhqdhi7d48xd-mipsel-unknown-linux-uclibc-binutils-2.28.1/bin/mipsel-unknown-linux-uclibc-strip
stripping (with command mipsel-unknown-linux-uclibc-strip and flags -S) in /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26/bin
patching script interpreter paths in /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26
checking for references to /build in /nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26...
/nix/store/p7rinh69advz23mcr26qk3arzs0ngzq9-uclibc-ng-1.0.30
/nix/store/kay5f22732j63ks6raskczaiy1ajha1c-xburst-tools-2011-12-26
```
