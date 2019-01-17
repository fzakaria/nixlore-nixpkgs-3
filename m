From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 00:52:34 +0000
Message-ID: <48637.rc248506406@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc230194722@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc230194722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248506406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,230 @@
> [...]
> +        gvfs
> +        hicolor-icon-theme
> +        lightlocker
> +        plank
> +        qgnomeplatform
> +        shared-mime-info
> +        xdg-user-dirs
> +        xfce4-13.tumbler

Yup, I think a service is a good idea. Is it needed here, or is `services.dbus.packages` enough?
