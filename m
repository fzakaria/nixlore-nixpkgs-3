From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal GHC 7.8.2 nix expression fails on OS X (hscolour has problems)
Date: Mon, 30 Jun 2014 14:00:16 +0000
Message-ID: <3129.c47534556@nixpkgs.nixlore.dev>
In-Reply-To: <3129@nixpkgs.nixlore.dev>
References: <3129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3129#issuecomment-47534556
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `nix-shell` is trying to access my global GHC/haddock install? If so that seems dodgy - it seems to me it should probably be using nix to get an appropriate version?

Edit: I see it's getting it from nix.
