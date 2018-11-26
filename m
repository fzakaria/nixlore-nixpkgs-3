From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pew: fix build
Date: Mon, 26 Nov 2018 06:57:58 +0000
Message-ID: <51051.c441537077@nixpkgs.nixlore.dev>
In-Reply-To: <51051@nixpkgs.nixlore.dev>
References: <51051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51051#issuecomment-441537077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51051&attempt_id=41065eab-2166-4fa9-977d-77352d48fe7c)

Attempted: pew

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*~' found under directory 'pew'
writing manifest file 'pew.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/3f4509q6was8bah3ryjlfaqqs08kvagi-pew-1.1.2
```
