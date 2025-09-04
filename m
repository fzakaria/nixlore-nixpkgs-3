From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to pass cabal2nix arguments to callCabal2nix
Date: Thu, 04 Sep 2025 11:56:59 +0000
Message-ID: <42051.c3253330550@nixpkgs.nixlore.dev>
In-Reply-To: <42051@nixpkgs.nixlore.dev>
References: <42051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42051#issuecomment-3253330550
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done with `callCabal2nixWithOptions` today.
