From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Sun, 12 Aug 2018 22:15:14 +0000
Message-ID: <44820.rc209469480@nixpkgs.nixlore.dev>
In-Reply-To: <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r209469480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -7,17 +7,22 @@ with stdenv.lib;
> [...]
> +    owner = "geoclue";
> +    repo = "geoclue";
> +    rev = version;
> +    sha256 = "11pvw7cif1jp305qag85br9pwda5h9in9377cwzy82wfb0inyrf2";
>    };
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" "devdoc"];

The spacing should be consistent.
