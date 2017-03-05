From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitpick: Init at 1.1
Date: Sun, 05 Mar 2017 20:50:13 +0000
Message-ID: <23389.c284261457@nixpkgs.nixlore.dev>
In-Reply-To: <23389@nixpkgs.nixlore.dev>
References: <23389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23389#issuecomment-284261457
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some investigation into that; it seems to me `buildPythonPackage` requires a package specification of some kind and supports a few (looks kinda like haskell's `.cabal` files to me).
Nitpick doesn't seem to have any in it's repo
