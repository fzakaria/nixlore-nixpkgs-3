From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Mon, 09 Sep 2019 06:50:35 +0000
Message-ID: <68231.c529324182@nixpkgs.nixlore.dev>
In-Reply-To: <68231@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#issuecomment-529324182
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason zeronet shouldn't be in python-modules instead of applications?

AFAIK, we should be asking the opposite, since putting a python package in `python-modules` incurs a larger maintenance burden. Having a package in `python-modules` is only useful if it's a library which can be used by other packages
