From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scrapy is broken
Date: Fri, 21 Dec 2018 00:33:50 +0000
Message-ID: <52229.c449187687@nixpkgs.nixlore.dev>
In-Reply-To: <52229@nixpkgs.nixlore.dev>
References: <52229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52229#issuecomment-449187687
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.scrapy` is still broken. (Though, `python36Packages.scrapy` works.) Now because of python 3.7 support. scrapy/scrapy#3326 does not apply to the 3.5.1 release, so I have requested a release from upstream: https://github.com/scrapy/scrapy/issues/3539
