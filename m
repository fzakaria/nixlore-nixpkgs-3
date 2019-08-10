From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chez and Haskell packages have no derivations
Date: Sat, 10 Aug 2019 16:22:44 +0000
Message-ID: <66383.c520161748@nixpkgs.nixlore.dev>
In-Reply-To: <66383@nixpkgs.nixlore.dev>
References: <66383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66383#issuecomment-520161748
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a bit of added explanation, the chez package has it's name defined as `chez-scheme` https://github.com/NixOS/nixpkgs/blob/4a3aa14c32cc8e78f35431eb43bc132cc7e2e36d/pkgs/development/compilers/chez/default.nix#L7
so `nix-env -i chez-scheme` would also work
