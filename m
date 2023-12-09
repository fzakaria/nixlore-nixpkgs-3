From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Sat, 09 Dec 2023 12:37:36 +0000
Message-ID: <60804.rc1421413322@nixpkgs.nixlore.dev>
In-Reply-To: <60804.rc1088858163@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev> <60804.rc1088858163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#discussion_r1421413322
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,59 @@ in
> [...]
> +
> +            This is mainly useful for minimalistic (desktop) environments. You
> +            may want to leave this disabled if you run a feature-rich desktop
> +            environment such as KDE, GNOME or Xfce as those handle the
> +            brightness keys themselves. However, enabling brightness control
> +            with this setting makes the control independent of X, so the keys
> +            work in non-graphical ttys, so you might want to consider using this
> +            instead of the default offered by the desktop environment.

Mentioned actkbd now.
