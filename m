From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use fetchgit's naming heuristic
Date: Thu, 19 May 2016 10:14:00 +0000
Message-ID: <12597.c220283457@nixpkgs.nixlore.dev>
In-Reply-To: <12597@nixpkgs.nixlore.dev>
References: <12597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12597#issuecomment-220283457
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the reasoning, do you mean that we are now getting different derivations between fetchgit and nix-prefetch-git because of this change ?

Would it be possible to implement nix-prefetch-git using nix-repl + fetchgit and get rid of the difference once and for all ?
