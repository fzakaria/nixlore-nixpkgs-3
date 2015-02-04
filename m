From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 17:56:15 +0000
Message-ID: <6144.c72904028@nixpkgs.nixlore.dev>
In-Reply-To: <6144@nixpkgs.nixlore.dev>
References: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144#issuecomment-72904028
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, we download release tarballs from Hackage, just like `cabal get` does. The environment this package builds in Nix is identical to that in which it builds on any other platform. There are no extra files, nor are there any files missing.
