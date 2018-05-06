From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-{Unstable,Staging}: 3.5 -> 3.7
Date: Sun, 06 May 2018 09:46:22 +0000
Message-ID: <39685.c386867180@nixpkgs.nixlore.dev>
In-Reply-To: <39685@nixpkgs.nixlore.dev>
References: <39685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39685#issuecomment-386867180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39685&attempt_id=683c7428-05ec-42d2-b8f7-17dc359e6178)

Attempted: wine, wine-staging

Partial log (click to expand)
```
tools/install-sh -m 644  tools/wrc/wrc.man /nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging/share/man/man1/wrc.1
STRIPPROG="strip" tools/install-sh  tools/wrc/wrc /nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging/bin/wrc
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging/share/man/
patching script interpreter paths in /nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging
checking for references to /build in /nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging...
cannot find section .dynamic
/nix/store/6iv60mmwq1llydxd2fzyn729jv3l0hch-wine-3.0
/nix/store/nfnq8j8nlljgwpdzvxdw3apvlrcspg5w-wine-3.7-staging
```
