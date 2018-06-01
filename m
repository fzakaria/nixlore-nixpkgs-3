From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 11:58:55 +0000
Message-ID: <41352.rc192373831@nixpkgs.nixlore.dev>
In-Reply-To: <41352.patch.397267a078d3@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev> <41352.patch.397267a078d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#discussion_r192373831
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dep2nix/default.nix b/pkgs/development/tools/dep2nix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Convert `Gopkg.lock` files from golang dep into `deps.nix`";
> +    license = licenses.bsd3;
> +    homepage = https://github.com/nixcloud.io/dep2nix;

I get a 404 for this URL.
