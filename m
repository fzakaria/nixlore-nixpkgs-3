From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Fri, 30 Dec 2016 21:26:27 +0000
Message-ID: <21495.c269823934@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269823934
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs, I see.. the nix-managed way used to work.. : -/

The stack-managed way has its complications -- now I need to thread some sort of a global $HOME through all my `shell.nix` files..
