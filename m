From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:25:33 +0000
Message-ID: <46488.c420048384@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420048384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=dfb0b805-103f-461a-9ec7-100214e27f3b)

Attempted: python27Packages.pydub, python36Packages.pydub

Partial log (click to expand)
```
Ran 88 tests in 14.819s

OK
...............................................................................................
----------------------------------------------------------------------
Ran 95 tests in 15.930s

OK
/nix/store/dj10c4bjvzizc55nprmcppl37zaczasz-python2.7-pydub-0.22.1
/nix/store/fwc1ji99klh1m9zdnx57yzrg198id5z9-python3.6-pydub-0.22.1
```
