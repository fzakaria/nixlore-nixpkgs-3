From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonist: init at 0.1
Date: Sat, 25 May 2019 02:57:27 +0000
Message-ID: <62030.rc287548602@nixpkgs.nixlore.dev>
In-Reply-To: <62030.patch.e38110ab6c5f@nixpkgs.nixlore.dev>
References: <62030@nixpkgs.nixlore.dev> <62030.patch.e38110ab6c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62030#discussion_r287548602
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/harmonist/default.nix b/pkgs/games/harmonist/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      Harmonist is a stealth coffee-break roguelike game. The game has a heavy
> +      focus on tactical positioning, light and noise mechanisms, making use of
> +      various terrain types and cones of view for monsters. Aiming for a
> +      replayable streamlined experience, the game avoids complex inventory
> +      management and character building, relying on items and player
> +      adaptability for character progression.
> +    '';
> +    homepage = https://harmonist.tuxfamily.org/;

Hint: We're going to deprecate unquoted URL syntax soon, if RFC 45 if approved.
