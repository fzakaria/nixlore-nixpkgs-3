From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Tue, 26 Mar 2019 12:10:17 +0000
Message-ID: <58277.rc269070259@nixpkgs.nixlore.dev>
In-Reply-To: <58277.rc269056663@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.rc269056663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r269070259
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/evince.nix b/nixos/modules/services/desktops/gnome3/evince.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ###### interface
> +
> +  options = {
> +
> +    services.gnome3.evince = {
> +
> +      enable = mkEnableOption ''
> +        Enables the user systemd and dbus services for Evince, the GNOME

Ooops, yes indeed it does.
