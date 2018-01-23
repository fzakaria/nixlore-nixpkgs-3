From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pixel-saver: init at 1.10
Date: Tue, 23 Jan 2018 22:09:43 +0000
Message-ID: <34185.rc163393164@nixpkgs.nixlore.dev>
In-Reply-To: <34185.patch.d48e704e38bc@nixpkgs.nixlore.dev>
References: <34185@nixpkgs.nixlore.dev> <34185.patch.d48e704e38bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34185#discussion_r163393164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pixel-saver/default.nix b/pkgs/desktops/gnome-3/extensions/pixel-saver/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    cp -r ${uuid} $out/share/gnome-shell/extensions
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Pixel Saver is designed to save pixel by fusing activity bar and title bar in a natural way";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jonafato ];
> +    homepage = https://github.com/daedalnix/pixel-saver;

The URL is broken (ea → ae)
