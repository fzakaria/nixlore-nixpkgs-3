From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Haskell Package Yesod to 1.4
Date: Mon, 06 Oct 2014 18:32:25 +0000
Message-ID: <4391.c58067787@nixpkgs.nixlore.dev>
In-Reply-To: <4391@nixpkgs.nixlore.dev>
References: <4391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4391#issuecomment-58067787
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not yet a Nix expert but I didn't explicitly downgrade optparse-applicative that would cause a breakage in tasty http://hydra.cryp.to/build/200095/nixlog/1/raw

The git-annex breakage is probably yesod related.  We'll have to fix that.
