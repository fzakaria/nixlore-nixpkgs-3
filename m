From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordend: init at 0.17.0
Date: Wed, 09 Dec 2026 20:10:26 +0000
Message-ID: <597060.rc4862894282@nixpkgs.nixlore.dev>
In-Reply-To: <597060.patch.7fbbcdd7e296@nixpkgs.nixlore.dev>
References: <597060@nixpkgs.nixlore.dev> <597060.patch.7fbbcdd7e296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060#discussion_r4862894282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209201026.5ZzjwPCqk_OEBdxLUaqny4AGdOuQ5-b9WLOcD0sO0Qg@z>

> diff --git a/pkgs/by-name/no/nordend/package.nix b/pkgs/by-name/no/nordend/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  meta = {
> +    description = "Fast, native file manager for Wayland, made for photographers";
> +    homepage = "https://github.com/0rgl/nordend-fm";
> +    changelog = "https://github.com/0rgl/nordend-fm/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "nordend";

Can you add yourself to maintainer-list.nix and then add a maintainers array here? Other than that it looks good to me :)
