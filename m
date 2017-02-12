From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added worker to nixpkgs
Date: Sun, 12 Feb 2017 17:30:33 +0000
Message-ID: <22704.rc100698536@nixpkgs.nixlore.dev>
In-Reply-To: <22704.rc100697925@nixpkgs.nixlore.dev>
References: <22704@nixpkgs.nixlore.dev> <22704.rc100697925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22704#discussion_r100698536
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +};
> +
> +buildInputs = with pkgs; [ xorg.libX11 ];
> +
> +meta = with stdenv.lib; {
> +homepage = "http://www.boomerangsworld.de/cms/worker/index.html";
> +description = "A two-pane file manager with advanced file manipulation features";
> +license = licenses.gpl2;

I do
