From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-github?
Date: Sat, 09 Dec 2017 11:36:17 +0000
Message-ID: <21732.c350450972@nixpkgs.nixlore.dev>
In-Reply-To: <21732@nixpkgs.nixlore.dev>
References: <21732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21732#issuecomment-350450972
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impure world might not have:

a) access to Nix expressions
b) ability to update Nix expressions

so `nix-prefetch-url -A` is not an option in those cases (like cabal2nix).
