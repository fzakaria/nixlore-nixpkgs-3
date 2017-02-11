From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce-timer-plugin: init at 1.6.0
Date: Sat, 11 Feb 2017 22:06:06 +0000
Message-ID: <22563.rc100678028@nixpkgs.nixlore.dev>
In-Reply-To: <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
References: <22563@nixpkgs.nixlore.dev> <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22563#discussion_r100678028
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  meta = {
> +    homepage = "http://goodies.xfce.org/projects/panel-plugins/${p_name}";
> +    description = "Battery plugin for Xfce panel";
> +    platforms = platforms.linux;
> +    license = lib.licenses.gpl2;

Delete `lib.` to fix evaluation.
