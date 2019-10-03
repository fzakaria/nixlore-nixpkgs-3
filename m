From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Thu, 03 Oct 2019 15:34:12 +0000
Message-ID: <66978.c537998399@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-537998399
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just merged #69186, so you could rebase this PR ontop of master and enable do-agent to get the better monitoring here :)

Nice, done, but unfortunately master has been broken for a week due to [vm test failures](https://hydra.nixos.org/build/102306786/nixlog/52) which means this is now semi-broken. Anyone looking to try image generation now will currently need to rebase this onto nixos-unstable instead and cherry-pick the #69186 merge on top of it.

EDIT: or apply #70027 which unblocks this and nixos-unstable.
