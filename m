From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Fri, 22 Nov 2019 21:56:14 +0000
Message-ID: <73254.c557709384@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-557709384
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh: I'm using https://direnv.net/ with `use_nix` to build my python project's local development environment. What should I be using instead or what should I be doing differently?

I think direnv's use_nix probably uses nix-shell. So you might not be able to use direnv.
