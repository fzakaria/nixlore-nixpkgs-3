From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell development nix-shell on mac os fails complaining about /nixpkgs/pkgs/os-specific/linux/systemd/default.nix:10:1
Date: Sat, 12 Nov 2016 19:59:36 +0000
Message-ID: <19294.c260144495@nixpkgs.nixlore.dev>
In-Reply-To: <19294@nixpkgs.nixlore.dev>
References: <19294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19294#issuecomment-260144495
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this sill an issue? It should be fairly straightforward to override the test dependencies (or disable the tests) in `configuration-common.nix` for darwin
