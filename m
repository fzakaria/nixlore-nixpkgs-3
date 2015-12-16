From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 12:58:59 +0000
Message-ID: <11750.c165097323@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165097323
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, maybe we should rename `*Gen` into `*Fun`, since that seems to be much more frequent convention now.

I forgot to mention, because `emacsPackagesNgGen` uses `makeScope` now, there's no reason for it to be a function of `emacs`. We can just have `emacsPackagesNg` as a plain set because overriding `emacs` overrides that dependency for all packages.
