From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added memcache, a memcache client library for haskell. (from hackage)
Date: Sat, 08 Nov 2014 21:37:50 +0000
Message-ID: <4899.c62279858@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899#issuecomment-62279858
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just create a `default.nix` using `cabal2nix` and register it at `pkgs/top-level/haskell-packages.nix`
