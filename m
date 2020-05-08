From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.7.3 -> 5.7.5
Date: Fri, 08 May 2020 17:21:20 +0000
Message-ID: <86995.c625924961@nixpkgs.nixlore.dev>
In-Reply-To: <86995@nixpkgs.nixlore.dev>
References: <86995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86995#issuecomment-625924961
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something I need to do to set up ulauncher to test it?

My understanding is that ulauncher needs to be installed with `nix-env` or put in the system packages list because I don't think `nix-build` populates `/run/current-system/sw/share/ulauncher` 
 or `$HOME/.nix-profile/share/ulauncher`.

https://github.com/NixOS/nixpkgs/blob/bee6c1a445a622d02dcf3eff2b81e660e23d2bf4/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch#L1-L10
