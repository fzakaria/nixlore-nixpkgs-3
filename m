From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-gtk: re-generate after applying NixOS/cabal2nix#70
Date: Sun, 20 Jul 2014 19:10:21 +0000
Message-ID: <3322.c49556278@nixpkgs.nixlore.dev>
In-Reply-To: <3322@nixpkgs.nixlore.dev>
References: <3322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3322#issuecomment-49556278
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please make those changes in cabal2nix instead of patching the file manually? That way, the necessary changes remain available when the package is updated, etc.
