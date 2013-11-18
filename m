From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Use propagatedUserEnvPkgs?
Date: Mon, 18 Nov 2013 19:19:57 +0000
Message-ID: <1230.c28728587@nixpkgs.nixlore.dev>
In-Reply-To: <1230@nixpkgs.nixlore.dev>
References: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230#issuecomment-28728587
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, if you guys want to change the wrapper or the Cabal builder to remedy this issue, then please do. I am all for it! All I care about is that the change doesn't break anything for users of `ghcWithPackages`. You are probably right that ghc-wrapper _should_ pick up the dependencies automatically. `ghcWithPackages` does it this way, and it works fine.
