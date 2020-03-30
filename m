From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 30 Mar 2020 21:57:20 +0000
Message-ID: <82082.rc400518982@nixpkgs.nixlore.dev>
In-Reply-To: <82082.patch.dc3a76ae0ae6@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.patch.dc3a76ae0ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r400518982
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Go engine modeled after AlphaGo Zero";
> +    homepage    = https://github.com/lightvector/katago;

You should quote the URL. The RFC to deprecate this syntax has been accepted for some time.
