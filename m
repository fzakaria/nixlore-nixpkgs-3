From: "aljones15" <aljones15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Thu, 22 Sep 2016 07:42:53 +0000
Message-ID: <14634.c248833967@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-248833967
X-GitHub-Login: aljones15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anything I can add to my default.nix to get it working today? I think just turning off the tests will work?

we could override the checkPhase with python -m unittest discover "__test.py" since tornado uses this pattern instead of the more usual "test__.py"

I'll google it, but if it is possuible to overide the check phase and that solves it then thanks,
