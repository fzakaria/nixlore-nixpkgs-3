From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rendersvg: init at 0.7.0
Date: Mon, 05 Aug 2019 11:49:16 +0000
Message-ID: <52433.rc310565244@nixpkgs.nixlore.dev>
In-Reply-To: <52433.patch.0913c1ee7b9b@nixpkgs.nixlore.dev>
References: <52433@nixpkgs.nixlore.dev> <52433.patch.0913c1ee7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52433#discussion_r310565244
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rendersvg/default.nix b/pkgs/applications/graphics/rendersvg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A SVG rendering application based on resvg";
> +    homepage = https://github.com/RazrFalcon/resvg/tree/master/tools/rendersvg;
> +    license = with licenses; [ mpl20 ];
> +    maintainers = with maintainers; [ flosse ];
> +    platforms = [ "x86_64-linux" ];

After a quick glance at the site I would have thought this to be `platforms.all`.
