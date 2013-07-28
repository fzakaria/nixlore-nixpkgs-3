From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:42:02 +0000
Message-ID: <784.c21682925@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682925
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jul 28, 2013 at 05:39:32AM -0700, Stewart Mackenzie wrote:

> > Do you mean that boost+cmake doesn't work in nixpkgs? We have dozens of
> > cmake
> > programs finding boost just fine, since many years.
> 
> Excellent, could you point out? I want to examine the src and see what is
> going on.

For example, many KDE programs use cmake and boost: pkgs/desktops/kde-4.\* .

This should bring more programs though:
$ grep -R 'cmake._boost|boost._cmake' *

Regards,
Lluís.
