From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.pylint build failure (test phase)
Date: Fri, 12 Apr 2019 15:39:55 +0000
Message-ID: <59356.c482621815@nixpkgs.nixlore.dev>
In-Reply-To: <59356@nixpkgs.nixlore.dev>
References: <59356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59356#issuecomment-482621815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't do any regression testing for Python 3.6 packages on 19.03 (only 2.7 and 3.7) so these bugs may indeed slip in. If you like to have this fixed, please open a PR. I will be closing this issue because I don't see much point in having issues for packages for which we don't actually test.
