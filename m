From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 21:54:17 +0000
Message-ID: <80552.c589343352@nixpkgs.nixlore.dev>
In-Reply-To: <80552@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#issuecomment-589343352
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the hypothesis bump really necessary? It essentially rebuilds all of python packges (it's a dependency of pytest, which is used heavily)

Depends if this is true: https://github.com/astropy/pytest-astropy/blob/master/setup.cfg#L41
I didn't try to patch it to accept an older version.
