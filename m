From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.reflex: dontCheck
Date: Sun, 09 Jun 2019 21:41:08 +0000
Message-ID: <62876.c500247834@nixpkgs.nixlore.dev>
In-Reply-To: <62876@nixpkgs.nixlore.dev>
References: <62876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62876#issuecomment-500247834
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How hard would it be to either bump haskell-src-exts or downgrade hlint? This is probably okay as a temporary workaround, but it sounds like anything using hlint will hit the samei ssue.
