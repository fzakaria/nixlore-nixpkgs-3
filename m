From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Fri, 12 Apr 2019 06:29:43 +0000
Message-ID: <59297.c482454430@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482454430
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiler builds don't seem to end. 20h and counting. :-( I have opened https://github.com/NixOS/hydra/issues/650. This looks like an issue with Hydra. Maybe it got stuck while copying the build products into the cache.
