From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vty
Date: Mon, 09 Jun 2014 08:13:39 +0000
Message-ID: <2854.c45469744@nixpkgs.nixlore.dev>
In-Reply-To: <2854@nixpkgs.nixlore.dev>
References: <2854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2854#issuecomment-45469744
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cabal override is required only for ghc < 7.8.x. This means that it should be made in `haskell-defaults.nix`.
