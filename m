From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-ghc-mod: add 5.0.1
Date: Wed, 20 Aug 2014 11:45:01 +0000
Message-ID: <3689.c52764447@nixpkgs.nixlore.dev>
In-Reply-To: <3689@nixpkgs.nixlore.dev>
References: <3689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3689#issuecomment-52764447
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so here's the situation:

works fine in vim after wrapping ghc-modi
doesn't work fine in emacs, emacs just hangs while waiting for `ghc-modi` for any command that uses it. I'm suspecting that it's waiting for `ghc-modi` to finish but considering its function, it doesn't. I don't know if this is a problem with the wrapper or with the elisp.
