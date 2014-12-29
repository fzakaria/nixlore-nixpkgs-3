From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Mon, 29 Dec 2014 11:35:42 +0000
Message-ID: <5463.c68250663@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68250663
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the `ghcjs` derivation in `pkgs/development/tools/haskell/ghcjs/default.nix` but the corresponding wrapper script in `pkgs/development/compilers/ghcjs/wrapper.nix`? Shouldn't these two live in the same directory?
