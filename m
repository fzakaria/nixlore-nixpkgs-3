From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward1: init at 0.1.28
Date: Thu, 14 Nov 2019 15:52:35 +0000
Message-ID: <73212.c553949710@nixpkgs.nixlore.dev>
In-Reply-To: <73212@nixpkgs.nixlore.dev>
References: <73212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73212#issuecomment-553949710
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl the package should be named as it is named on PyPI, in normalized form. Checking on PyOI, I see `awkward` and `awkward1` for the names of the packages. This is what the attributes should be called.

We suffix packages with e.g. `_1` if we include part of the version of the package in it. But here there is no need, because the two packages are simply named differently already.
