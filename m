From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: init at 3.1.0
Date: Mon, 25 Mar 2019 14:36:23 +0000
Message-ID: <58051.rc268671632@nixpkgs.nixlore.dev>
In-Reply-To: <58051.patch.128f616851f9@nixpkgs.nixlore.dev>
References: <58051@nixpkgs.nixlore.dev> <58051.patch.128f616851f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58051#discussion_r268671632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0xngk8wgj5k27mh3bcrf2wwzqr8a3g0d4pc5i5vcavnnaj03j44m";
> +  };
> +
> +  # see: https://github.com/persepolisdm/persepolis/blob/3.1.0/setup.py#L130
> +  doCheck = false;
> +
> +  desktopItem = makeDesktopItem {

There is a better desktop file in `xdg` directory already:

https://github.com/persepolisdm/persepolis/blob/master/xdg/com.github.persepolisdm.persepolis.desktop
