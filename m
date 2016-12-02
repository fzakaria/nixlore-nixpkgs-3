From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-notification: init at 5.4
Date: Fri, 02 Dec 2016 14:37:54 +0000
Message-ID: <20855.rc90651749@nixpkgs.nixlore.dev>
In-Reply-To: <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
References: <20855@nixpkgs.nixlore.dev> <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20855#discussion_r90651749
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix b/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Tray status icon, which notifies us when new email arrives";
> +    homepage = "http://www.nongnu.org/mailnotify/";
> +    license = "GPL-3";

that should be `lib.licenses.gpl3`
