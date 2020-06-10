From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-modules/lib: rename doJailbreak
Date: Wed, 10 Jun 2020 05:51:27 +0000
Message-ID: <35278.c641738817@nixpkgs.nixlore.dev>
In-Reply-To: <35278@nixpkgs.nixlore.dev>
References: <35278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35278#issuecomment-641738817
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, still important. Only nixpkgs uses the word 'jailbreak' to mean ignoring Cabal version bounds. Cabal itself uses `--allow-newer` and `--allow-older`.

I also don't see "jailbreak" in the nixpkgs manual, so we should document it (or whatever better name is used).
