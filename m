From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 25 May 2016 05:49:48 +0000
Message-ID: <14634.c221479341@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-221479341
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could override the checkPhase with `python -m unittest discover "*_test.py"` since `tornado` uses this pattern instead of the more usual `"test_*.py"`
