From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:59:21 +0000
Message-ID: <784.c21683120@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21683120
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do you mean that boost+cmake doesn't work in nixpkgs? We have dozens
> > > of
> > > cmake
> > > programs finding boost just fine, since many years.
> 
> For example, many KDE programs use cmake and boost: pkgs/desktops/kde-4.\* .
> 
> This should bring more programs though:
> $ grep -R 'cmake._boost|boost._cmake' *

Okay so I'm looking for a cross-platform application (especially with
windows support) that uses boost+cmake. (I should have been clear earlier,
the constraints are cross-platform+boost+cmake), sadly nothing came up from
your grep command except all my mozart-oz stuff.

^S
