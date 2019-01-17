From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 02:45:44 +0000
Message-ID: <48637.rc248523194@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248523194
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/elementary-session-settings/default.nix b/pkgs/desktops/elementary/desktop/elementary-session-settings/default.nix
> @@ -0,0 +1,93 @@
> +{ stdenv, fetchFromGitHub, substituteAll, writeScript, elementary, gnome-keyring, gnome-session, wingpanel, orca, at-spi2-core, elementary-default-settings }:
> +
> +let
> +
> +  #
> +  # ─── ENSURES PLANK GETS ELEMENTARY'S DEFAULT DOCKITEMS ────────────────────────────

Could you add here some more info why is this necessary and how upstream does this?
