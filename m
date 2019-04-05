From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Fri, 05 Apr 2019 01:55:13 +0000
Message-ID: <43017.c480122600@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-480122600
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for `haskell.nix` (used to be referred to as `nix-tools`) is at https://input-output-hk.github.io/haskell.nix/

Notably we are using it mostly with a somewhat crude hack to make `lib:ghc` reinstallable (https://gitlab.haskell.org/ghc/ghc/merge_requests/490). I'm waiting for @Ericson2314 to clean up his settings file managing and then rebase it ontop of that. It should make the reinstallable `lib:ghc` even easier.
