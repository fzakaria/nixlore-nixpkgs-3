From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add list-tries
Date: Wed, 18 Sep 2013 06:14:46 +0000
Message-ID: <983.c24643143@nixpkgs.nixlore.dev>
In-Reply-To: <983@nixpkgs.nixlore.dev>
References: <983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/983#issuecomment-24643143
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a naming convention. The attribute for `list-tries` should be called `listTries`. If `list-tries` ever occurs as a dependency of another package, then this is the name that `cabal2nix` will generate for the dependency.
