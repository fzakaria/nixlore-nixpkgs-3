From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 17:10:54 +0000
Message-ID: <42918.c402229052@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402229052
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: This is a transient test failure of cvxopt and apparently was introduced by (my) commit 156e910b6d2dc09923187574e1a33b08c7a69940, "pythonPackages.cvxopt: 1.1.7 -> 1.1.9" in which I also added glpk, gsl and fftw support. One of those is probably responsible, maybe https://github.com/cvxopt/cvxopt/issues/120 is relevant (I basically only read the title).

I don't have any time to continue right now. So in case anybody else feels like it, go ahead.
