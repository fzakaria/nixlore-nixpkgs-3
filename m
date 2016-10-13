From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.car is broken due to missing dependency
Date: Thu, 13 Oct 2016 21:57:56 +0000
Message-ID: <19527.c253650946@nixpkgs.nixlore.dev>
In-Reply-To: <19527@nixpkgs.nixlore.dev>
References: <19527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19527#issuecomment-253650946
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, we're going to have to fix `nlopt`. They've fixed it in the master branch, but have yet to release a new version: https://github.com/stevengj/nlopt/issues/87. If it doesn't get done soon, we should consider supporting Octave 3.x in order to un-break dozens of R packages.
