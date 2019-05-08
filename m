From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Wed, 08 May 2019 13:37:48 +0000
Message-ID: <61142.c490488748@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-490488748
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned this on IRC, but just so it isn't lost (and so other people can give opinions too):

I wonder if the expression being `callPackage`d should change from pythonPackages to python2Packages. I say this remembering back to several PRs now moving overrides from all-packages.nix in to the per-package expression.

@adisbladis suggested using `pythonXPackages.callPackage`, but I'm not familiar with that.
