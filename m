From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Mon, 07 May 2018 19:00:23 +0000
Message-ID: <40046.c387168134@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-387168134
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp indeed there is no way easy way to be idempotent. So I hope my PR is sufficient.

[BTW https://nixos.org/nixos/nix-pills/basic-dependencies-and-hooks.html which I wrote goes into the hooks more slowly than the manual. I'm curious whether it is more readable.]
