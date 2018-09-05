From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran wrapper adds a number of unused arguments on Darwin
Date: Wed, 05 Sep 2018 21:01:13 +0000
Message-ID: <46044.c418880088@nixpkgs.nixlore.dev>
In-Reply-To: <46044@nixpkgs.nixlore.dev>
References: <46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46044#issuecomment-418880088
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be propagated to everything that uses gfortran? I think using `gccStdenv` for gfortran packages might be a better in that case, it's less likely to cause other problems.
