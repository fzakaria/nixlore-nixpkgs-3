From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 2019-01-16 -> 1.5.5
Date: Sat, 10 Aug 2019 15:19:38 +0000
Message-ID: <66389.c520156864@nixpkgs.nixlore.dev>
In-Reply-To: <66389@nixpkgs.nixlore.dev>
References: <66389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66389#issuecomment-520156864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Suggestions are how this application should be packaged according to the qt documentation.
> 
> Could you give a link to that documentation? I couldn't find anything about your changes in the [Nixpkgs docs](https://nixos.org/nixpkgs/manual/#ssec-qt-applications) (or didn't understand it enough).
> 
> That wrapQtAppsHook was introduced by [51d7803](https://github.com/NixOS/nixpkgs/commit/51d78034a1db78f8ce0ea3ba6fa20be590ed0ca2) btw and I don't really understand what it does anyway, so no hard feelings about your suggestions.

See https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt

The part about using `mkDerivation` and not using anything from `qt5.*` set.
