From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 14:31:50 +0000
Message-ID: <43282.r143413111@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#pullrequestreview-143413111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking much better! With this PR, these `/share/zsh/{themes,site-functions,plugins/*}` directories will probably become a convention for how to package zsh stuff on Nix, so I think it deserves an entry in the docs. Would you mind adding such an entry? Would be somewhere in the Nixpkgs manual. This would then be something we can link people to if they want to package zsh stuff and have it work with nixpkgs' conventions.
