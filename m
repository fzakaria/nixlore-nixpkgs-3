From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix closure size on OSX
Date: Tue, 13 Jun 2017 14:31:04 +0000
Message-ID: <26550.c308135405@nixpkgs.nixlore.dev>
In-Reply-To: <26550@nixpkgs.nixlore.dev>
References: <26550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26550#issuecomment-308135405
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what static means, it compiles haskell packages statically. Otherwise it does need to depend on warp.

So we should only enable reference stripping for `pkgs.purescript`.
