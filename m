From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Fri, 21 Feb 2020 11:59:38 +0000
Message-ID: <80552.c589624395@nixpkgs.nixlore.dev>
In-Reply-To: <80552@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#issuecomment-589624395
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, this is awkward. Hmm....
> 
> @FRidh are you okay with a `hypothesis_5` attr in the pythonPackages package set? similar to when we had pytest_4?

I'm testing this locally. Which packages would have to be overridden to use hypothesis_5 in this case? Anything "downstream" from pytest-astropy? I did a naive test with just pytest-astropy which works fine if tested with nix-review*. But I'm getting out of my depth here. 

*) A test in python3.7-sunpy-1.0.6 failed. Seems unrelated though.
