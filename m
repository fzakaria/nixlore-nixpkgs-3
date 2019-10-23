From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.webtest fails to build
Date: Wed, 23 Oct 2019 15:47:08 +0000
Message-ID: <71824.c545508841@nixpkgs.nixlore.dev>
In-Reply-To: <71824@nixpkgs.nixlore.dev>
References: <71824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71824#issuecomment-545508841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. See also https://github.com/NixOS/nixpkgs/pull/71792. Something really weird is going on with using namespace packages in builds since the `setuptools` change.
