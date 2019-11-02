From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Sat, 02 Nov 2019 19:20:58 +0000
Message-ID: <72506.c549073006@nixpkgs.nixlore.dev>
In-Reply-To: <72506@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#issuecomment-549073006
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, what @rvolosatovs said. I also ran this by @adisbladis in the #nixos IRC channel and they confirmed that this is normal and even desirable.

I think there's a broader conversation to be had about plugin/package management policy as the "updates a million things" behavior is the standard workflow for plugins/packages in other Nixpkgs subsystems (e.g., Vim, Ruby). It's definitely surprising for people coming from outside of Nix and I'm not totally sold on it. But in the context of this particular PR, this is actually the blessed path.
