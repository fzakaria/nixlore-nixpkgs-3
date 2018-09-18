From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 17:14:45 +0000
Message-ID: <46554.rc218519461@nixpkgs.nixlore.dev>
In-Reply-To: <46554.patch.52403787c7f5@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev> <46554.patch.52403787c7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#discussion_r218519461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ pbr six ];
> +
> +  # does not work due missing secrets file
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jd/tenacity;
> +    description = "Retrying library for Python";

`"Routines for retrying code"`
