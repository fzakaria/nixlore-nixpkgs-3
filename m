From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 21:15:37 +0000
Message-ID: <60176.rc278321164@nixpkgs.nixlore.dev>
In-Reply-To: <60176.rc278285920@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.rc278285920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278321164
X-GitHub-Login: jtojnar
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

No reference to this in update walker. According to 452b25b6c33c04a745008457fcb9f8f45de054c0 it is used by some @Phreedom’s tool, possibly https://github.com/Phreedom/nixpkgs-monitor, which refers to it in its source code.
