From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Thu, 20 Aug 2015 17:38:51 +0000
Message-ID: <8129.c133089633@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-133089633
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs @peti If anything like that GHC < 7.8. I do not have problems with haddock on GHC 7.8 and GHC 7.10 only GHC 7.6. According to what I have read. If there was a way (which I have not tried since I only need GHC 7.6 on one project) to pass `--ghc-options=-optP-P` to `cabal haddock` only on GHC 7.6 that would be best.
