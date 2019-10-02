From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport] corebird: drop discontinued package and replace with cawbird
Date: Wed, 02 Oct 2019 22:17:09 +0000
Message-ID: <70287.c537705112@nixpkgs.nixlore.dev>
In-Reply-To: <70287@nixpkgs.nixlore.dev>
References: <70287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70287#issuecomment-537705112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to get rid of the `corebird` attr in `aliases.nix`?

No, the `throw` you added to `all-packages.nix` belongs in `aliases.nix`.
See https://github.com/NixOS/nixpkgs/blob/d33e497b1b450e1c1140376903e82ce07b526178/pkgs/top-level/aliases.nix#L33
