From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govendor: init at 1.0.9
Date: Mon, 10 Sep 2018 16:46:20 +0000
Message-ID: <46485.rc216393430@nixpkgs.nixlore.dev>
In-Reply-To: <46485.rc216365705@nixpkgs.nixlore.dev>
References: <46485@nixpkgs.nixlore.dev> <46485.rc216365705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46485#discussion_r216393430
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/govendor/default.nix b/pkgs/development/tools/govendor/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "kardianos";
> +    repo = "govendor";
> +    rev = "v${version}";
> +    sha256 = "0g02cd25chyijg0rzab4xr627pkvk5k33mscd6r0gf1v5xvadcfq";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/golang/dep;

oops, nice catch
