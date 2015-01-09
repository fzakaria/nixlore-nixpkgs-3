From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Fri, 09 Jan 2015 20:44:13 +0000
Message-ID: <5647.c69395989@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69395989
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Did you try using `overrideDerivation?` I think it works well, very few lines needed to provide your own (exact) version of a package, given that the build system interface is mostly the same.

no, that doesn't work. The stable nix expression uses precompiled files (e.g. `http://download.gimp.org/pub/gimp/v2.8/gimp-2.8.14.tar.bz2`) instead of source code.

> - What's the ultimate goal for development packages in nixpkgs?

I think there is no _ultimate goal_. I'd rather say everyone has its own goal ;-)
