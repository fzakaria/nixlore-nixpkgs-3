From: "non-Jedi" <non-Jedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: pint: init at 0.7.2
Date: Sun, 13 Nov 2016 20:59:29 +0000
Message-ID: <20370.rc87721559@nixpkgs.nixlore.dev>
In-Reply-To: <20370.rc87719971@nixpkgs.nixlore.dev>
References: <20370@nixpkgs.nixlore.dev> <20370.rc87719971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20370#discussion_r87721559
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14909,6 +14909,22 @@ in {
> [...]
> +    version = "0.7.2";
> +
> +    meta = {
> +      description = "Physical quantities module";
> +      license = licenses.bsd3;
> +    };
> +
> +    src = pkgs.fetchFromGitHub {

Wasn't aware of this policy. Could I ask what's the rationale? It seems like it would be better to use packages provided closer to the point of development when available.
