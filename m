From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc882.http-media failed to build on 20.03
Date: Tue, 24 Mar 2020 01:58:30 +0000
Message-ID: <83186.c602962710@nixpkgs.nixlore.dev>
In-Reply-To: <83186@nixpkgs.nixlore.dev>
References: <83186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83186#issuecomment-602962710
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20.03 is still using LTS-14 (ghc-8.6.5) as the main package set, so there may be lots of Haskell packages that don't compile under ghc-8.8.

If you want to use ghc-8.8 packages, I suggest you use `master`, which is currently on LTS-15 (ghc-8.8).
