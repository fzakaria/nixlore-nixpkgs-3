From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc8 upper bounds
Date: Sun, 31 Jan 2016 20:30:01 +0000
Message-ID: <12731.c177602211@nixpkgs.nixlore.dev>
In-Reply-To: <12731@nixpkgs.nixlore.dev>
References: <12731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12731#issuecomment-177602211
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

..but I only see `pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix` _referring_ to package versions, not defining them, and in the case of `circle-packing` I need a new version -- 0.1.0.5 isn't defined in `hackage-packages.nix`...
