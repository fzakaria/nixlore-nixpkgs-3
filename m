From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslib: init at 0.2.0
Date: Sat, 13 Oct 2018 08:14:31 +0000
Message-ID: <47985.c429521472@nixpkgs.nixlore.dev>
In-Reply-To: <47985@nixpkgs.nixlore.dev>
References: <47985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47985#issuecomment-429521472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47985&attempt_id=2af63850-a0ff-40ff-8b6c-4c82861a5cc5)

Attempted: python3Packages.sslib

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.sslib

Partial log (click to expand)
```
writing top-level names to sslib.egg-info/top_level.txt
reading manifest file 'sslib.egg-info/SOURCES.txt'
writing manifest file 'sslib.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/25jdx7ijygrmfyk5cajdp2j8r3mdv13f-python3.6-sslib-0.2.0
```
