From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Sat, 29 Oct 2016 23:44:31 +0000
Message-ID: <19944.rc85650351@nixpkgs.nixlore.dev>
In-Reply-To: <19944.patch.e05082861a05@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev> <19944.patch.e05082861a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#discussion_r85650351
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6715,6 +6716,7 @@ in
>    db53 = callPackage ../development/libraries/db/db-5.3.nix { };
>    db6 = db60;
>    db60 = callPackage ../development/libraries/db/db-6.0.nix { };
> +  db62 = callPackage ../development/libraries/db/db-6.2.nix { };

Any reason not to bump 6.0 to 6.2?
