From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal GHC 7.8.2 nix expression fails on OS X (hscolour has problems)
Date: Mon, 30 Jun 2014 21:49:05 +0000
Message-ID: <3129.c47591906@nixpkgs.nixlore.dev>
In-Reply-To: <3129@nixpkgs.nixlore.dev>
References: <3129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3129#issuecomment-47591906
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying my global, 2.14.2 version of haddock to `/nix/store/xdd317cy3rinmrypr6c0cqy5zfvddca8-ghc-7.8.2/bin/haddock` has fixed the problem. This seems really dodgy though.
