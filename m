From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: R16 -> R17
Date: Mon, 20 Mar 2017 14:52:09 +0000
Message-ID: <24123.rc106920975@nixpkgs.nixlore.dev>
In-Reply-To: <24123.patch.82969c69d3b2@nixpkgs.nixlore.dev>
References: <24123@nixpkgs.nixlore.dev> <24123.patch.82969c69d3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24123#discussion_r106920975
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10531,7 +10531,7 @@ with pkgs;
>      spidermonkey = spidermonkey_1_8_5;
>      python = python27;
>      sphinx = python27Packages.sphinx;
> -    erlang = erlangR16;
> +    erlang = erlangR17;

Can't it build against 18? Would be nice to not lock to particular versions as much as we can get away with it.
