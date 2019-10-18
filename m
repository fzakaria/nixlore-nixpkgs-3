From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Fri, 18 Oct 2019 08:32:50 +0000
Message-ID: <66390.rc336375643@nixpkgs.nixlore.dev>
In-Reply-To: <66390.rc320017644@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.rc320017644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r336375643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +        "$out/share/mandelbulber2/examples/gradients - reflectance and transparency.fract" \
> +        "$out/share/mandelbulber2/examples/gradients - specular highlights.fract" \
> +        "$out/share/mandelbulber2/examples/transparency reflectance roughness textures.fract" \
> +        "$out/share/mandelbulber2/examples/Sebastian Jennen collection - license Creative Commons  (CC-BY 4.0)/aexion blue-sky-two-suns.fract" \
> +        "$out/share/mandelbulber2/examples/Krzysztof Marczak collection - license Creative Commons (CC-BY 4.0)/Construct by Ectoplaz 2.fract" \
> +        "$out/share/mandelbulber2/data/mandelbulber_1.21_defaults.fract" \
> +        "$out/share/doc/mandelbulber2/NEWS"; do
> +      substituteInPlace "$f" --replace "/usr" "$out"

Could you add a comment linking to the upstream issue?
