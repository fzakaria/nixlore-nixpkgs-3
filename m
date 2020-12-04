From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] perl: build deterministically
Date: Fri, 04 Dec 2020 12:00:06 +0000
Message-ID: <45064.c738745788@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064#issuecomment-738745788
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I agree that the perl build should be reproducible, will try to have a look at this PR a bit later.

Some links on the current status in Debian/Arch/openSUSE:
- https://ismypackagereproducibleyet.org/?pkg=perl&query=query (In openSUSE it's marked as reproducible) 
- https://build.opensuse.org/package/show/openSUSE%3AFactory/perl
- https://tests.reproducible-builds.org/debian/rb-pkg/unstable/amd64/perl.html
- https://tests.reproducible-builds.org/archlinux/core/perl/perl-5.32.0-3-x86_64.pkg.tar.zst.html
- https://bugs.debian.org/972559
- https://github.com/Perl/perl5/issues/16657
