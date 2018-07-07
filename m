From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Sat, 07 Jul 2018 16:43:11 +0000
Message-ID: <42922.c403228235@nixpkgs.nixlore.dev>
In-Reply-To: <42922@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#issuecomment-403228235
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting myself:

> I had same problem in past and fixed it by supplying qt.conf:

I've checked that `qt.conf` doesn't fix the issue. Probably those (`libxcb.so`, for example) should be present on `LD_LIBRARY_PATH`
