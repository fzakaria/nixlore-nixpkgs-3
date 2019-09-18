From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contrast: init at 0.0.2
Date: Wed, 18 Sep 2019 19:04:17 +0000
Message-ID: <69030.rc325843806@nixpkgs.nixlore.dev>
In-Reply-To: <69030.rc325841615@nixpkgs.nixlore.dev>
References: <69030@nixpkgs.nixlore.dev> <69030.rc325841615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69030#discussion_r325843806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/contrast/default.nix b/pkgs/applications/accessibility/contrast/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = [
> +    cairo
> +    dbus
> +    glib
> +    gtk3
> +    libhandy
> +    pango
> +  ];

This will no longer be necessary with https://github.com/NixOS/nixpkgs/pull/68552.
