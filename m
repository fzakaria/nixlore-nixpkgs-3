From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 3.13 -> 3.14
Date: Thu, 30 Aug 2018 09:17:00 +0000
Message-ID: <45753.c417249962@nixpkgs.nixlore.dev>
In-Reply-To: <45753@nixpkgs.nixlore.dev>
References: <45753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45753#issuecomment-417249962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45753&attempt_id=8c4cb145-150d-499a-8fcd-5ea53b83d97d)

Attempted: wineUnstable, wineStaging

Partial log (click to expand)
```
tools/install-sh -m 644  tools/wrc/wrc.man /nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging/share/man/man1/wrc.1
STRIPPROG="strip" tools/install-sh  tools/wrc/wrc /nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging/bin/wrc
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging/share/man/
patching script interpreter paths in /nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging
checking for references to /build in /nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging...
cannot find section .dynamic
/nix/store/mg3bvqc88c80v5avvsrpac6jzws4dzal-wine-3.14
/nix/store/nyksvjpp7gss53qkbh17h4v4f5p7ilm9-wine-3.14-staging
```
