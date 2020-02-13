From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.217 -> 0.218
Date: Thu, 13 Feb 2020 16:32:17 +0000
Message-ID: <80021.r358367165@nixpkgs.nixlore.dev>
In-Reply-To: <80021@nixpkgs.nixlore.dev>
References: <80021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80021#pullrequestreview-358367165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

unable to build:

```
  Unable to open output file 'build/generated/mame/machine/mulcd.hxx'
  make: *** [makefile:1723: build/generated/mame/machine/mulcd.hxx] Error 255
cannot build derivation '/nix/store/56rwqr6rfh93jb3sysa66firfqjgc62m-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 2 copied (1.7 MiB), 0.2 MiB DL]
error: build of '/nix/store/56rwqr6rfh93jb3sysa66firfqjgc62m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80021
1 package failed to build:
mame
```
