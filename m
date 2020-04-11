From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not respect shell variables like NIX_PATH
Date: Sat, 11 Apr 2020 22:48:05 +0000
Message-ID: <85037.c612528984@nixpkgs.nixlore.dev>
In-Reply-To: <85037@nixpkgs.nixlore.dev>
References: <85037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85037#issuecomment-612528984
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue does not belong to nixpkgs the collection of packages.
Questions can be posted to our Discourse https://discourse.nixos.org
Nix issue tracker: https://github.com/NixOS/nix/issues

> --run "echo $NIX_PATH"

> 'echo "$var"'

Better stick to single quotes in your examples.
