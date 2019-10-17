From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates primarily for Python 3.8 support
Date: Thu, 17 Oct 2019 10:01:21 +0000
Message-ID: <71222.c543102119@nixpkgs.nixlore.dev>
In-Reply-To: <71222@nixpkgs.nixlore.dev>
References: <71222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71222#issuecomment-543102119
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zope_testrunner` is not failing. I am now collecting for all our zope packages the methods they use. Also consider writing a zope hook that will force the `pkg_util` approach instead.
