From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Thu, 11 May 2017 21:38:47 +0000
Message-ID: <25717.c300924394@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-300924394
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

work-around: set `NIX_REMOTE="daemon"`
