From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 01:48:13 +0000
Message-ID: <50293.c438507228@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438507228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=b29d0c7d-6777-4d53-b1af-04411354bbf0)

Attempted: scons, wafHook

The following builds were skipped because they don't evaluate on x86_64-darwin: wxmupen64plus

Partial log (click to expand)
```
reading manifest file 'engine/scons.egg-info/SOURCES.txt'
writing manifest file 'engine/scons.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/fggjl23nqvlpvrhf4jkvc1vz28sdm39c-scons-3.0.1
/nix/store/9n0jcspanh03ncklxz5bjvnl2sygaxry-hook
```
