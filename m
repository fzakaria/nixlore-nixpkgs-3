From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Fri, 13 Dec 2019 17:51:49 +0000
Message-ID: <75074.c565540108@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#issuecomment-565540108
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, @adisbladis. Could you explain a little more why it’s unsafe to mix pip2nix python packages with nixpkgs python packages? Note the pip2nix README says:

“Major difference between pip2nix and pypi2nix is that pip2nix can be used to extend nixpkgs Python package set and reuse its package functions where pypi2nix maintains separate package tree from nixpkgs. Bot approaches have their own pros and cons.”

@datakurre, could you comment on this pull request regarding documentation on mixing pip2nix python packages with nixpkgs python packages?
