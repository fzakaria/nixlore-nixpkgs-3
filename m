From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rendersvg: init at 0.7.0
Date: Sun, 04 Aug 2019 20:46:12 +0000
Message-ID: <52433.rc310403103@nixpkgs.nixlore.dev>
In-Reply-To: <52433.rc242353772@nixpkgs.nixlore.dev>
References: <52433@nixpkgs.nixlore.dev> <52433.rc242353772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52433#discussion_r310403103
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rendersvg/default.nix b/pkgs/applications/graphics/rendersvg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  cargoSha256 = "1ahw4q6nyq6jqxy1lcpbwyf3ip38cwc7lcsk6z0kjdcr7ngf71nn";
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +    pango
> +    gdk_pixbuf
> +    qtbase

done :)
