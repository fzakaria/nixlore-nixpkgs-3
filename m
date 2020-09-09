From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Wed, 09 Sep 2020 16:08:52 +0000
Message-ID: <84246.rc485733432@nixpkgs.nixlore.dev>
In-Reply-To: <84246.patch.0ef1be0aa1f9@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.patch.0ef1be0aa1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r485733432
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16185,6 +16185,10 @@ in
>      erlang = erlangR21;
>    };
>  
> +  couchdb3 = callPackage ../servers/http/couchdb/3.0.0.nix {

shouldn't the filename be `3.nix` instead?
