From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package set: normalize all attribute names
Date: Fri, 12 Apr 2019 13:39:13 +0000
Message-ID: <49691.c482578050@nixpkgs.nixlore.dev>
In-Reply-To: <49691@nixpkgs.nixlore.dev>
References: <49691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49691#issuecomment-482578050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, use `pytho(nix)` to generate a list of attribute names, and check with the PyPI index whether a package exists with that name. If so, good. If not, then likely it needs to be fixed.

Furthermore, when checking this, it's possible to check whether the attribute name is normalized.
