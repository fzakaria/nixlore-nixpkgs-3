From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Sun, 28 Apr 2019 18:00:17 +0000
Message-ID: <60176.rc279205350@nixpkgs.nixlore.dev>
In-Reply-To: <60176.rc278285920@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.rc278285920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r279205350
X-GitHub-Login: worldofpeace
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

Most of GNOME's wiki pages have a mention of the git repository, and even in this case where it's an old
url `https://git.gnome.org/browse/mousetweaks` it still redirects to GitLab.

There's not a lot of references to this attribute and I don't even see it documented anywhere. I'd say it's safe to not
use it, though I do see a place for it being useful as you mentioned @JohnAZoidberg.
