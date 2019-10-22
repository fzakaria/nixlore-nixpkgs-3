From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dde-kwin: init at 5.0.0
Date: Tue, 22 Oct 2019 20:40:00 +0000
Message-ID: <71614.rc337738541@nixpkgs.nixlore.dev>
In-Reply-To: <71614.rc337530526@nixpkgs.nixlore.dev>
References: <71614@nixpkgs.nixlore.dev> <71614.rc337530526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71614#discussion_r337738541
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-kwin/default.nix b/pkgs/desktops/deepin/dde-kwin/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = deepin.updateScript { name = "${pname}-${version}"; };
> +
> +  meta = with stdenv.lib; {
> +    description = "KWin configures on DDE";

Indeed, it is grammatically incorrect. I think I can open an issue as well to change it to this.
