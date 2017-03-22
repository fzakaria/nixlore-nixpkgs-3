From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gmtp: init at 1.3.10
Date: Wed, 22 Mar 2017 10:19:21 +0000
Message-ID: <24178.rc107376134@nixpkgs.nixlore.dev>
In-Reply-To: <24178.rc107267329@nixpkgs.nixlore.dev>
References: <24178@nixpkgs.nixlore.dev> <24178.rc107267329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24178#discussion_r107376134
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gmtp/default.nix b/pkgs/applications/misc/gmtp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +                  gsettings_desktop_schemas wrapGAppsHook];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A simple MP3 and Media player client for UNIX and UNIX like systems.";
> +    homepage = "https://gmtp.sourceforge.io";
> +    platforms = stdenv.lib.platforms.linux;

Done, will squash the commits once everything looks good.
