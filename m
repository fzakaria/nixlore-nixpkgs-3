From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Fri, 15 May 2020 02:24:13 +0000
Message-ID: <87855.c628988070@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#issuecomment-628988070
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased #87854 on top of this branch and the build errors out.

```
❯ nix-build -A go-neb
these derivations will be built:
  /nix/store/684dm913a8cxm17d28bll4xisdmyb9ns-go-neb-unstable-2020-04-09.drv
building '/nix/store/684dm913a8cxm17d28bll4xisdmyb9ns-go-neb-unstable-2020-04-09.drv'...
unpacking sources
unpacking source archive /nix/store/hkgrpqcwqizxxgsq0rpp5brv1rpm5ag0-source
source root is source
patching sources
configuring
cp: cannot stat 'vendor/go.mod': No such file or directory
builder for '/nix/store/684dm913a8cxm17d28bll4xisdmyb9ns-go-neb-unstable-2020-04-09.drv' failed with exit code 1
error: build of '/nix/store/684dm913a8cxm17d28bll4xisdmyb9ns-go-neb-unstable-2020-04-09.drv' failed
```
