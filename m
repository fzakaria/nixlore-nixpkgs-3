From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.cufflinks: init at 0.12.0
Date: Thu, 19 Oct 2017 12:40:43 +0000
Message-ID: <30541.rc145686737@nixpkgs.nixlore.dev>
In-Reply-To: <30541.patch.c6adc2e3487e@nixpkgs.nixlore.dev>
References: <30541@nixpkgs.nixlore.dev> <30541.patch.c6adc2e3487e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30541#discussion_r145686737
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cufflinks/default.nix b/pkgs/development/python-modules/cufflinks/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/santosjorge/cufflinks;
> +    description = "Productivity Tools for Plotly + Pandas";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ globin ];
> +    platforms = stdenv.lib.platforms.all;

same
