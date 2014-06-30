From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Mon, 30 Jun 2014 13:41:00 +0000
Message-ID: <3112.c47532315@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-47532315
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the idea of adding these kind of hacks to the generic builder. I believe it's fine to create a variant of the default builder that's optimized for this kind of interactive use case, but the default builder should become _simpler_, really, not more complicated.
