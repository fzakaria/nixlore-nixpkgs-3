From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Move Python modules/packages to python-packages.nix
Date: Fri, 11 Dec 2015 09:47:42 +0000
Message-ID: <11572.c163891619@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572#issuecomment-163891619
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 
- bsddb3 works
- pygame would't work with python 3, so disabled it for py3k
- everything else seems to build and work
- nox review needs to be done
