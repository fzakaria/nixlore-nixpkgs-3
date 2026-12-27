From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-usbtmc: rename from 'usbtmc' to fix build
Date: Sun, 27 Dec 2026 13:45:28 +0000
Message-ID: <608046.rc5066581578@nixpkgs.nixlore.dev>
In-Reply-To: <608046.patch.5059c7acc380@nixpkgs.nixlore.dev>
References: <608046@nixpkgs.nixlore.dev> <608046.patch.5059c7acc380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608046#discussion_r5066581578
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227134528.ctdDyVDnWP-dTizo9iuAUqkgeO6A9ubxNTMbAsb7Kzw@z>

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -892,6 +892,7 @@ mapAliases {
>    upass = throw "'upass' has been removed, as its upstream repository has been archived"; # Added 2026-11-08
>    update_checker = throw "'update_checker' has been renamed to/replaced by 'update-checker'"; # Converted to throw 2025-10-29
>    uranium = throw "'uranium' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
> +  usbtmc = throw "'usbtmc' has been renamed to 'python-usbtmc', to match the upstream name"; # Added 2026-12-27

I would prefer to use implicit alias for now, `usbtmc = python-usbtmc` which will give convered to throw later
