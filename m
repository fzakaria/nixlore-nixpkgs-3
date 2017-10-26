From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uvcdynctrl: init at 0.2
Date: Thu, 26 Oct 2017 02:55:00 +0000
Message-ID: <30806.rc147035738@nixpkgs.nixlore.dev>
In-Reply-To: <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
References: <30806@nixpkgs.nixlore.dev> <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30806#discussion_r147035738
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uvcdynctrl/default.nix b/pkgs/os-specific/linux/uvcdynctrl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A simple interface for devices supported by the linux UVC driver";
> +    homepage = http://guvcview.sourceforge.net;
> +    maintainers = [ stdenv.lib.maintainers.puffnfresh ];
> +    platforms = stdenv.lib.platforms.linux;
> +  };

`license = stdenv.lib.licenses.gpl3Plus;`
