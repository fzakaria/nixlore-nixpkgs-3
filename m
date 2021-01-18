From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quadrafuzz: init at 0.1.1
Date: Mon, 18 Jan 2021 00:15:43 +0000
Message-ID: <74046.rc559261794@nixpkgs.nixlore.dev>
In-Reply-To: <74046.patch.754755052591@nixpkgs.nixlore.dev>
References: <74046@nixpkgs.nixlore.dev> <74046.patch.754755052591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74046#discussion_r559261794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quadrafuzz/default.nix b/pkgs/applications/audio/quadrafuzz/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jpcima/quadrafuzz;
> +    description = "Multi-band fuzz distortion plugin";
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
