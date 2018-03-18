From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Sun, 18 Mar 2018 15:58:38 +0000
Message-ID: <34971.rc175293679@nixpkgs.nixlore.dev>
In-Reply-To: <34971.rc175236094@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev> <34971.rc175236094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#discussion_r175293679
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,41 +1,54 @@
> [...]
>    '';
>  
>    meta = {
>      homepage    = "https://godotengine.org";
>      description = "Free and Open Source 2D and 3D game engine";
>      license     = stdenv.lib.licenses.mit;
> -    platforms   = stdenv.lib.platforms.linux;
> +    platforms   = [ "i646-linux" "x86_64-linux" ];

That was a very stupid typo — thank you for catching it…
