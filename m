From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tre-command: init at 0.2.2
Date: Sun, 03 Nov 2019 20:38:27 +0000
Message-ID: <72738.rc341871256@nixpkgs.nixlore.dev>
In-Reply-To: <72738@nixpkgs.nixlore.dev>
References: <72738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72738#discussion_r341871256
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tre/default.nix b/pkgs/tools/system/tre/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoSha256 = "1lf7g96jh7apw537a0sm3a1ivf36bbxqbzllldjkbrh0x0fb4wpb";
> +  verifyCargoDeps = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Tree command, improved";
> +    homepage = https://github.com/dduan/tre;

Please quote the url.
