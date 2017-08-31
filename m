From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion: 3-2015061300 -> 3-2017050501
Date: Thu, 31 Aug 2017 05:30:18 +0000
Message-ID: <28723.c326193862@nixpkgs.nixlore.dev>
In-Reply-To: <28723@nixpkgs.nixlore.dev>
References: <28723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28723#issuecomment-326193862
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    getting status of ‘/tmp/nix-build-nixpkgs-tarball-17.09pre1234.abcdef.drv-0/nixpkgs/pkgs/applications/window-managers/clfswm’: No such file or directory

Yeah a lot of other PRs are getting this. Also clfswm is marked as broken too. (Also I find it weird how it's set to [fetch from master](https://github.com/NixOS/nixpkgs/blob/a2de9c334a5901f57ae41aa134d9fbd83b802fb8/pkgs/applications/window-managers/clfswm/default.nix#L10) even though that's not deterministic.)
