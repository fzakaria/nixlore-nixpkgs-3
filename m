From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Wed, 29 Jan 2020 23:46:48 +0000
Message-ID: <65399.c580016993@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-580016993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I opened #75405 two months ago to fix `muse`, but aside from some nitpicking over whether to use Qt `mkDerivation` or `wrapQtAppsHook`, it seems to have been ignored and `muse` is still broken. Meanwhile, other PRs are being merged in both styles. Is one of `mkDerivation` or `wrapQtAppsHook` preferred over the other?

I merged it. It's not that big of a deal as long as it's fixed. In general we should just do what the docs say.
