From: "snawaz" <snawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_GHC_DOCDIR not set properly
Date: Sun, 31 May 2020 20:09:06 +0000
Message-ID: <76837.c636522139@nixpkgs.nixlore.dev>
In-Reply-To: <76837@nixpkgs.nixlore.dev>
References: <76837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76837#issuecomment-636522139
X-GitHub-Login: snawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And while we fix this, I hope we also set another variable `HIE_HOOGLE_DATABASE` to `${ghcEnv}/share/doc/hoogle/default.hoo` (as required by [`haskell-ide-engine`][1] so that it works out of the box without any user settings.


[1]: https://github.com/haskell/haskell-ide-engine#docs-on-hovercompletion
