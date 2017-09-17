From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install 1.24 attempts to create /homeless-shelter/.cabal/config causing builds to break
Date: Sun, 17 Sep 2017 01:58:25 +0000
Message-ID: <16144.c330007029@nixpkgs.nixlore.dev>
In-Reply-To: <16144@nixpkgs.nixlore.dev>
References: <16144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16144#issuecomment-330007029
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue still exists: If you write a Nix package that runs `cabal build`, you're going to have to be aware of it and apply the workaround.

I opened a [Cabal issue](https://github.com/haskell/cabal/issues/4770). If they're not interested in fixing it there, then I think we ought to reopen this as a documentation issue here.
