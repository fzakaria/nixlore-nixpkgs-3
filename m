From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 16:32:25 +0000
Message-ID: <44086.c441705199@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441705199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=cdbea77e-bc18-4aba-92d7-4b2fd6e2965a)

Attempted: paperless

Partial log (click to expand)
```
writing manifest file 'python_dotenv.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
cannot build derivation '/nix/store/ryga3y4zv58brbnyr4sqfsp84yjw7zdd-python3-3.6.7-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5qi0smwz5jspybngpp56ai31j2mwmxf-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g5qi0smwz5jspybngpp56ai31j2mwmxf-paperless-2.6.0-pre.drv' failed
```
