From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Thu, 19 Dec 2019 14:09:04 +0000
Message-ID: <75897.rc359876779@nixpkgs.nixlore.dev>
In-Reply-To: <75897.rc359609508@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev> <75897.rc359609508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#discussion_r359876779
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitor/default.nix b/pkgs/applications/misc/monitor/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    glib
> +    gtk3
> +    pantheon.granite
> +    pantheon.wingpanel
> +    libgee
> +    libgtop
> +    libwnck3
> +    libxml2

Meson doesn't have it in its dependencies but the README lists it as a dependency, which confused me. I'll remove it.
