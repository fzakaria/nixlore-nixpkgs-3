From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: Remove
Date: Wed, 15 Jan 2020 23:29:55 +0000
Message-ID: <77690.rc367161373@nixpkgs.nixlore.dev>
In-Reply-To: <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
References: <77690@nixpkgs.nixlore.dev> <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77690#discussion_r367161373
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -27,6 +27,7 @@ with lib;
>      (mkRemovedOptionModule [ "services.osquery" ] "The osquery module has been removed")
>      (mkRemovedOptionModule [ "services.fourStore" ] "The fourStore module has been removed")
>      (mkRemovedOptionModule [ "services.fourStoreEndpoint" ] "The fourStoreEndpoint module has been removed")
> +    (mkRemovedOptionModule [ "programs" "way-cooler" ] "The Way Cooler module has been removed")

I think it wouldn't hurt to have a better error message here either
