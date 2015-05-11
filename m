From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Mon, 11 May 2015 01:53:27 +0000
Message-ID: <7792.c100737236@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-100737236
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wipe out GHC and try again, hoping everything comes from a binary cache or is otherwise consistent. If you want to be sure it works then run with `--option build-use-substitutes false` which will make the packages consistent at least on your system. Of course anything that later mixes those with a binary cache will potentially be broken…
