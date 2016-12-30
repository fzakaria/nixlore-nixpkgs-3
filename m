From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Fri, 30 Dec 2016 18:38:13 +0000
Message-ID: <21200.c269806462@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-269806462
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls /private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-hscolour-1.24.1.drv-0/hscolour-1.24.1/dist/build/Language/Haskell/
HsColour        HsColour.dyn_hi HsColour.dyn_o  HsColour.hi     HsColour.o
```
