From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordend: init at 0.17.0
Date: Wed, 09 Dec 2026 20:11:06 +0000
Message-ID: <597060.rc4862903059@nixpkgs.nixlore.dev>
In-Reply-To: <597060.rc4862894282@nixpkgs.nixlore.dev>
References: <597060@nixpkgs.nixlore.dev> <597060.rc4862894282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060#discussion_r4862903059
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209201106.qDrWduftLNbbQMjrT3G6WANEDdcdHHWHyllCjM_mli0@z>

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

Also I would suggest to leave the PR template (the checkbox list) in place.
