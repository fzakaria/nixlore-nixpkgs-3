From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-mailwatch-plugin: init at 1.2.0
Date: Sun, 12 Feb 2017 09:31:05 +0000
Message-ID: <22562.rc100687349@nixpkgs.nixlore.dev>
In-Reply-To: <22562.rc100677949@nixpkgs.nixlore.dev>
References: <22562@nixpkgs.nixlore.dev> <22562.rc100677949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22562#discussion_r100687349
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ pkgconfig intltool libxfce4util libxfce4ui xfce4panel
> +    libxfcegui4 xfconf gtk exo ];
> +
> +  meta = {
> +    homepage = "http://goodies.xfce.org/projects/panel-plugins/${p_name}";
> +    description = "Mailwatch plugin for Xfce panel";
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.AndersonTorres ];

Whops, Copy/Paste fail.
