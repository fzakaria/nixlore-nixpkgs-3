From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:48:46 +0000
Message-ID: <46488.c420055715@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420055715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=84ded39f-6b26-428c-8d67-5a4af046de92)

Attempted: python27Packages.pydub, python36Packages.pydub

Partial log (click to expand)
```
Ran 87 tests in 109.680s

OK
..............................................................................................
----------------------------------------------------------------------
Ran 94 tests in 124.977s

OK
/nix/store/s9df6ls41kjivg70y8vfb8nbvb897iz1-python2.7-pydub-0.22.1
/nix/store/8ximl9x23vf7smj6rs6nwhkvxhfh5bhc-python3.6-pydub-0.22.1
```
