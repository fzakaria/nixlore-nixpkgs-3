From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mattermost-api: skip check
Date: Wed, 15 Aug 2018 10:26:12 +0000
Message-ID: <45053.c413157050@nixpkgs.nixlore.dev>
In-Reply-To: <45053@nixpkgs.nixlore.dev>
References: <45053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45053#issuecomment-413157050
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see in `configuration.nix` - https://github.com/NixOS/nixpkgs/blob/a783f7f72560a3046f3b08f27ed2521b219eb059/pkgs/development/haskell-modules/configuration-nix.nix#L56

In my mind, `configuration.nix` is for things which are unlikely to be fixed but `configuration-common.nix` is for transient failures. You're right however that this distinction is not very clear.
