From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 21:04:49 +0000
Message-ID: <60176.rc278317499@nixpkgs.nixlore.dev>
In-Reply-To: <60176.rc278285920@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.rc278285920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278317499
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/mousetweaks/default.nix b/pkgs/applications/accessibility/mousetweaks/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      The features can be activated and configured through the Universal Access
> +      panel of the GNOME Control Center.
> +    '';
> +    homepage = https://wiki.gnome.org/Projects/Mousetweaks;
> +    license = licenses.gpl2;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.johnazoidberg ];
> +    repositories.git = https://gitlab.gnome.org/GNOME/mousetweaks;

72 derivations have it so it's at least an unwritten convention. Doesn't seem to be used right now but might be useful in the future.
