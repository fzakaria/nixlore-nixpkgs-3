From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 18 Dec 2019 13:29:07 +0000
Message-ID: <75449.c567031231@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-567031231
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit out of ideas. The upstream version for `haskell-lsp` is 0.19 by now, and `ghcide` is once again behind. It does not compile with the newer `haskell-lsp`, that's the latest thing I tried now. Do I have to pin the version of `haskell-lsp` at 0.18 somewhere? Is this a manual process that gets stuck every time upstream versions get out of sync?
