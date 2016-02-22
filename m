From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS fails to build on the latest release-15.09
Date: Mon, 22 Feb 2016 18:51:32 +0000
Message-ID: <13364.c187315830@nixpkgs.nixlore.dev>
In-Reply-To: <13364@nixpkgs.nixlore.dev>
References: <13364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13364#issuecomment-187315830
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was fixed on master here: https://github.com/NixOS/nixpkgs/pull/13093

The problem came to light due to: https://github.com/haskell/cabal/commit/af19fb2c2d231d8deff1cb24164a2bf7efb8905a
