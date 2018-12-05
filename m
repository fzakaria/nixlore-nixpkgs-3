From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 14:18:19 +0000
Message-ID: <51562.rc239081731@nixpkgs.nixlore.dev>
In-Reply-To: <51562.rc239077393@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.rc239077393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239081731
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Go engine modeled after AlphaGo Zero";
> +    homepage    = https://github.com/gcp/leela-zero;
> +    license     = licenses.gpl3;
> +    maintainers = maintainers.averelld;

Fixed. This doesn't give any errors when doing nixos-rebuild, how can I force evaluation of this section?
