From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Sun, 24 Aug 2014 18:03:05 +0000
Message-ID: <3721.c53201594@nixpkgs.nixlore.dev>
In-Reply-To: <3721@nixpkgs.nixlore.dev>
References: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721#issuecomment-53201594
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this change break doctests? I think doctest uses the GHC API and thus won't find the packages?
