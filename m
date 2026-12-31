From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient: fix build by removing git-url-parse
Date: Thu, 31 Dec 2026 08:28:53 +0000
Message-ID: <607198.c8248849086@nixpkgs.nixlore.dev>
In-Reply-To: <607198@nixpkgs.nixlore.dev>
References: <607198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607198#issuecomment-8248849086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082853.8qmJOVsib9LXjLHsTZK0Cli6E8X5mLQNVJhCsBDq6j0@z>

gradient is also broken on 26.11 now, but picking this patch didn't help for me.  Hydra's attempts: https://hydra.nixos.org/build/359073229#tabs-buildsteps  (this is just for your information; I only noticed when wading through regressions)
