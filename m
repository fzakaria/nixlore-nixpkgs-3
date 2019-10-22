From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dde-kwin: init at 5.0.0
Date: Tue, 22 Oct 2019 13:54:27 +0000
Message-ID: <71614.rc337530526@nixpkgs.nixlore.dev>
In-Reply-To: <71614.patch.11a0602b3d95@nixpkgs.nixlore.dev>
References: <71614@nixpkgs.nixlore.dev> <71614.patch.11a0602b3d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71614#discussion_r337530526
X-GitHub-Login: romildo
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

Maybe _KWin configuration for Deepin Desktop Environment_ is a better description. The upstream one seems grammatically wrong to me.
