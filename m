From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper-haskell: 0.1.0.2 -> 0.2.1.0
Date: Sat, 11 Aug 2018 16:28:15 +0000
Message-ID: <44874.c412285857@nixpkgs.nixlore.dev>
In-Reply-To: <44874@nixpkgs.nixlore.dev>
References: <44874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44874#issuecomment-412285857
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might work but I'm not sure it would. You could add the correct version of aeson to this list, https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2370 and then when the packages are regenerated use that package explicitly `{ aeson = aeson_1_2_4_0 }`.
