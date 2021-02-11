From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-hud: init at 19.10.1
Date: Thu, 11 Feb 2021 15:42:19 +0000
Message-ID: <74085.rc574604708@nixpkgs.nixlore.dev>
In-Reply-To: <74085.patch.71bd36eb8d7c@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev> <74085.patch.71bd36eb8d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085#discussion_r574604708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp -r {$src/usr/lib/plasma-hud,$out/bin}/plasma-hud
> +    cp -r {$src,$out}/etc
> +  '';
> +  meta = with lib;{
> +    license = licenses.gpl2;
> +    homepage = "https://github.com/Zren/plasma-hud";
> +    platforms = platforms.unix;
> +    description = "Run menubar commands, much like the Unity 7 Heads-Up Display (HUD)";

Missing maintainers.
