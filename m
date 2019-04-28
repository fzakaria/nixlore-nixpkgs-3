From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] luarocks-nix,luaPackages: formatting and additions; awesome: docs!
Date: Sun, 28 Apr 2019 08:21:22 +0000
Message-ID: <60343.c487356988@nixpkgs.nixlore.dev>
In-Reply-To: <60343@nixpkgs.nixlore.dev>
References: <60343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60343#issuecomment-487356988
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall fine.
yep the pkgs/development/lua-modules/generated-packages.nix being different enough for git to rewrite it is a pain. I agree changes must be done to luarocks-nix so that the output is clean and stable (it's different because I tended to do little tweaks everytime which ended up regenerating the whole thing anyway). Please submit your changes to luarocks-nix. I know it's a mess so don't hold back :p
I wonder how other software work but I wouldn't mind transfer ownership to the nixos org.
