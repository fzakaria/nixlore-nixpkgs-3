From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-proxy2: 2.0.36 -> 2.0.39
Date: Mon, 03 Feb 2020 18:02:13 +0000
Message-ID: <79085.c581540115@nixpkgs.nixlore.dev>
In-Reply-To: <79085@nixpkgs.nixlore.dev>
References: <79085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79085#issuecomment-581540115
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, should I rebase this PR to resolve the merge conflict?

Yep.

To add yourself as a maintainer of the package you need to add your metadata at https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix, and in the `maintainers` meta attribute of the package https://github.com/NixOS/nixpkgs/blob/90dd157cdeb0124671ecaae5d06a076211a4cb27/pkgs/tools/networking/dnscrypt-proxy2/default.nix#L21
