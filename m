From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Fri, 28 Feb 2020 16:14:21 +0000
Message-ID: <81125.c592583869@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-592583869
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! I think I'll make one more change to the way cabal2nix is
defined, to use runCommand instead of raw mkDerivation (to get the local
build and substituting settings right).
