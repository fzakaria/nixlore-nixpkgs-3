From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: init at v11
Date: Mon, 19 Feb 2018 15:56:21 +0000
Message-ID: <35066.rc169114649@nixpkgs.nixlore.dev>
In-Reply-To: <35066.rc169045369@nixpkgs.nixlore.dev>
References: <35066@nixpkgs.nixlore.dev> <35066.rc169045369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35066#discussion_r169114649
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp *.js $out/share/gnome-shell/extensions/${uuid}
> +    cp -r extra $out/share/gnome-shell/extensions/${uuid}
> +    cp -r icons $out/share/gnome-shell/extensions/${uuid}
> +    cp -r locale $out/share/gnome-shell/extensions/${uuid}
> +    cp -r schemas $out/share/gnome-shell/extensions/${uuid}
> +    cp metadata.json $out/share/gnome-shell/extensions/${uuid}
> +    cp settings.ui $out/share/gnome-shell/extensions/${uuid}
> +  '';

Fixed.
