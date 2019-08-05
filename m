From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] horizon: 20190716 -> 1.0.0
Date: Mon, 05 Aug 2019 02:10:02 +0000
Message-ID: <56497.rc310419816@nixpkgs.nixlore.dev>
In-Reply-To: <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev> <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497#discussion_r310419816
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +		wrapProgram "$out/bin/horizon-eda" "''${gappsWrapperArgs[@]}"
> +	'';
> +
> +	enableParallelBuilding = true;
> +
> +	meta = with stdenv.lib; {
> +		description = "A free EDA software to develop printed circuit boards";
> +		homepage = https://github.com/carrotIndustries/horizon;

Please quote.
