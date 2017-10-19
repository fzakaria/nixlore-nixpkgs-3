From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.cufflinks: init at 0.12.0
Date: Thu, 19 Oct 2017 12:40:33 +0000
Message-ID: <30541.rc145686698@nixpkgs.nixlore.dev>
In-Reply-To: <30541.patch.22de3b48cf38@nixpkgs.nixlore.dev>
References: <30541@nixpkgs.nixlore.dev> <30541.patch.22de3b48cf38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30541#discussion_r145686698
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorlover/default.nix b/pkgs/development/python-modules/colorlover/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/jackparmer/colorlover;
> +    description = "Color scales in Python for humans";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ globin ];
> +    platforms = stdenv.lib.platforms.all;

no need for this as it is set by `buildPythonPackage`
