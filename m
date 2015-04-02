From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The version of cabal in 'master' is unsupported by ghc-mod under ghc 7.8
Date: Thu, 02 Apr 2015 19:56:58 +0000
Message-ID: <7133.c89025524@nixpkgs.nixlore.dev>
In-Reply-To: <7133@nixpkgs.nixlore.dev>
References: <7133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7133#issuecomment-89025524
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the bug is in `ghc-mod`. What are we supposed to do about it? As far as I can tell, the only thing we could do is downgrade to an old version of `cabal-install`. That's hardly desirable, is it?
