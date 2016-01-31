From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc8 upper bounds
Date: Sun, 31 Jan 2016 20:21:06 +0000
Message-ID: <12731.c177601031@nixpkgs.nixlore.dev>
In-Reply-To: <12731@nixpkgs.nixlore.dev>
References: <12731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12731#issuecomment-177601031
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` is a generated file and any changes you make here will be lost the next time it's re-generated. The proper way to make changes such as these is to add overrides in `pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix`.
