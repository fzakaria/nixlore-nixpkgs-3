From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sun, 01 Mar 2020 06:17:49 +0000
Message-ID: <81317.rc386080731@nixpkgs.nixlore.dev>
In-Reply-To: <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev> <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#discussion_r386080731
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -87,6 +100,7 @@ common =
>            "--with-dbi=${perlPackages.DBI}/${perl.libPrefix}"
>            "--with-dbd-sqlite=${perlPackages.DBDSQLite}/${perl.libPrefix}"
>            "--with-www-curl=${perlPackages.WWWCurl}/${perl.libPrefix}"
> +	  "BDW_GC_LIBS=\"-lgc -lgccpp\""

same as above.
