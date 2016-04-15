From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: init vis at 0.2x (nightly)
Date: Fri, 15 Apr 2016 20:28:18 +0000
Message-ID: <14737.c210631656@nixpkgs.nixlore.dev>
In-Reply-To: <14737@nixpkgs.nixlore.dev>
References: <14737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14737#issuecomment-210631656
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @joachifm. I'm wondering about updating the "Package Naming" section of the manual.

You say:

> I believe the guidelines currently require pkgname-git-year-month-day.

Which is a reference to the [NixPkgs Manual: Package Naming](https://nixos.org/nixpkgs/manual/#sec-package-naming), which say:

> If package is fetched from git's commit then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also add "git" to the name - e.g., "pkgname-git-2014-09-23".

You retract this idea by saying 

> the Nix tools would parse the resulting name as a package named vis-git with version 1970

 Should we update the NixPkgs manual to update this naming convention? Perhaps replace it with the "nightly" idea?
