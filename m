From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Fri, 17 May 2019 11:40:45 +0000
Message-ID: <61114.c493423478@nixpkgs.nixlore.dev>
In-Reply-To: <61114@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#issuecomment-493423478
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mirrored the structure of Haskell/Idris/Lua/Python for the with-packages naming, so I think that's the right location.

This makes sense to me, although if we’re doing that we might want to mirror the `rubyPackages_2_5` convention for the top-level attributes for consistency there as well.
