From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotenv: fix broken package
Date: Tue, 12 Nov 2019 02:24:28 +0000
Message-ID: <73256.c552704831@nixpkgs.nixlore.dev>
In-Reply-To: <73256@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256#issuecomment-552704831
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cptrodolfox Ah okay, I see.

Could you update this PR to just mark `dotenv` as `dontCheck`, and make sure to keep your change where you remove it from the `broken-packages` list?

Please remove the other changes from this PR (updating `pkgs/development/haskell-modules/hackage-packages.nix`, and the `default-package-overrides` list).
