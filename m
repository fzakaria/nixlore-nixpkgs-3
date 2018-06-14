From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Thu, 14 Jun 2018 20:24:34 +0000
Message-ID: <37598.c397426810@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-397426810
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the version before the rebase, I managed to build a Haskell package with lots of dependencies (`stack`) fully statically: https://github.com/nh2/static-haskell-nix/tree/master/static-stack

Now we just have to get it working on the latest nixpkgs, and figure out the `haddock` problems (see [here](https://github.com/nh2/static-haskell-nix/blob/36502ed8e271cfb9db97a680886e0f1f2309cfea/static-stack/musl-nixpkgs.nix#L56-L64)).
