From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Fri, 14 Jul 2017 14:03:55 +0000
Message-ID: <24432.c315367620@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-315367620
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was reading this https://static.domenkozar.com/nixpkgs-manual-sphinx-exp/stdenv.xml.html

And it mentioned that:

> A list of dependencies used by stdenv to set up the environment for the build. For each dependency dir, the directory /bin, if it exists, is added to the PATH environment variable. Other environment variables are also set up via a pluggable mechanism. For instance, if buildInputs contains Perl, then the lib/site_perl subdirectory of each input is added to the PERL5LIB environment variable. See ? for details.

Perhaps a similar technique can be used for PHP extensions when they are just supplied as part of `buildInputs`.
