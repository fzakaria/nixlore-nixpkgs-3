From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No ipfs repo found after nixos-rebuild
Date: Sun, 14 May 2017 11:26:09 +0000
Message-ID: <25759.c301305969@nixpkgs.nixlore.dev>
In-Reply-To: <25759@nixpkgs.nixlore.dev>
References: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759#issuecomment-301305969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That too would be an option. Could we maybe even use something like `if system.stateVersion <= 17.03 then "/var/lib/ipfs/.ipfs" else "/var/lib/ipfs"? It seems like that option is there for exactly something like this.
