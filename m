From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell shellFor: Fix hoogle
Date: Mon, 24 Feb 2020 15:26:56 +0000
Message-ID: <80845.c590380879@nixpkgs.nixlore.dev>
In-Reply-To: <80845@nixpkgs.nixlore.dev>
References: <80845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80845#issuecomment-590380879
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that fixed it for me. If you deem it worth, you could add a test to check the hoogle database exists in `pkgs/test/haskell-shellFor/default.nix`
