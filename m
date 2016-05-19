From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use fetchgit's naming heuristic
Date: Thu, 19 May 2016 10:22:35 +0000
Message-ID: <12597.c220285307@nixpkgs.nixlore.dev>
In-Reply-To: <12597@nixpkgs.nixlore.dev>
References: <12597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12597#issuecomment-220285307
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They use the same script (minus some wrappers). I'd like to get the same hash as for `builtins.fetchgit` and `builtins.fetchTarball`
