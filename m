From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix HFuse build
Date: Wed, 16 Jul 2014 10:06:33 +0000
Message-ID: <3295.c49145220@nixpkgs.nixlore.dev>
In-Reply-To: <3295@nixpkgs.nixlore.dev>
References: <3295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3295#issuecomment-49145220
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please make that change in cabal2nix, i.e. at https://github.com/NixOS/cabal2nix/blob/master/src/Cabal2Nix/PostProcess.hs#L228?
