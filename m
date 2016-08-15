From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Mon, 15 Aug 2016 08:51:53 +0000
Message-ID: <14860.c239756584@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-239756584
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latter needs nix support for catching exceptions (and assertions)

`builtins.tryEval` catches (some) errors. broken errors for instance is caught. It's not really documented, but [this article](https://medium.com/@MrJamesFisher/nix-by-example-a0063a1a4c55#.adsmtouke) have some information.
