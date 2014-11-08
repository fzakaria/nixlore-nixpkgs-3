From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added memcache, a memcache client library for haskell. (from hackage)
Date: Sat, 08 Nov 2014 21:18:51 +0000
Message-ID: <4899.c62279227@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899#issuecomment-62279227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build expression needs to be registered in `pkgs/top-level/haskell-packages.nix`, too, otherwise it won't be visible.
