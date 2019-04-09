From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: init at 1.0.2
Date: Tue, 09 Apr 2019 12:47:37 +0000
Message-ID: <59071.rc273472463@nixpkgs.nixlore.dev>
In-Reply-To: <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
References: <59071@nixpkgs.nixlore.dev> <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59071#discussion_r273472463
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/azimuth/default.nix b/pkgs/games/azimuth/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      huge game world to explore, lots of little puzzles to solve, dozens of
> +      weapons and upgrades to find and use, and a wide variety of enemies and
> +      bosses to tangle with.
> +    '';
> +
> +    license = stdenv.lib.licenses.gpl3Plus;
> +    homepage = https://mdsteele.games/azimuth/index.html;
> +    maintainers = with stdenv.maintainers; [ marius851000 ];

Use `with stdenv.lib.maintainers;` here.
