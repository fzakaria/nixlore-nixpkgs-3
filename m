From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-design-icons: init at 3.2.89
Date: Sat, 29 Dec 2018 22:32:19 +0000
Message-ID: <52969.rc244515621@nixpkgs.nixlore.dev>
In-Reply-To: <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
References: <52969@nixpkgs.nixlore.dev> <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52969#discussion_r244515621
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "3200+ Material Design Icons from the Community";
> +    longDescription = ''
> +      Material Design Icons' growing icon collection allows designers and
> +      developers targeting various platforms to download icons in the format,
> +      color and size they need for any project.
> +    '';
> +    homepage = https://materialdesignicons.com;
> +    license = licenses.ofl;

Probably best to be save and list both licenses (https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
