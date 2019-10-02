From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coz: init at 0.2.0
Date: Wed, 02 Oct 2019 19:37:01 +0000
Message-ID: <68981.rc330733534@nixpkgs.nixlore.dev>
In-Reply-To: <68981.patch.22871453f3b9@nixpkgs.nixlore.dev>
References: <68981@nixpkgs.nixlore.dev> <68981.patch.22871453f3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68981#discussion_r330733534
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/coz/default.nix b/pkgs/development/tools/analysis/coz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "plasma-umass";
> +    repo = "coz";
> +    rev = version;
> +    sha256 = "0a55q3s8ih1r9x6fp7wkg3n5h1yd9pcwg74k33d1r94y3j3m0znr";
> +  };
> +
> +  buildInputs = [
> +    nodejs

`node` is only required for the viewer, which is not built from this expression.
