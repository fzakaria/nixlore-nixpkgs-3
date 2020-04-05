From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-postgresql: don't check
Date: Sun, 05 Apr 2020 07:05:38 +0000
Message-ID: <84272.c609369580@nixpkgs.nixlore.dev>
In-Reply-To: <84272@nixpkgs.nixlore.dev>
References: <84272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84272#issuecomment-609369580
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout are you sure it's marked as broken? I admit I had `allowBroken = true` in config before but after removing it this package seems to build. Also I don't see it in `broken` section of `configuration-hackage2nix.yaml`. Can you please check this again?
