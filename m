From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:46:50 +0000
Message-ID: <46488.c420055125@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420055125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=21339ec8-6cc2-4afd-b47c-9ef2a110ec47)

Attempted: python27Packages.pydub, python36Packages.pydub

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jaaijnjcwkxvgjg8c8ljf0hd1jqdmxab-python3.6-pydub-0.22.1
checking for references to /build in /nix/store/jaaijnjcwkxvgjg8c8ljf0hd1jqdmxab-python3.6-pydub-0.22.1...
running install tests
...............................................................................................
----------------------------------------------------------------------
Ran 95 tests in 20.676s

OK
/nix/store/nm5hszg4qnl49c35kwsiij4isv5v20q6-python2.7-pydub-0.22.1
/nix/store/jaaijnjcwkxvgjg8c8ljf0hd1jqdmxab-python3.6-pydub-0.22.1
```
