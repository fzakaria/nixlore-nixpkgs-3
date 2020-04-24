From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 24 Apr 2020 18:31:48 +0000
Message-ID: <85810.rc414780609@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414780609
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm/default.nix b/pkgs/development/python-modules/wasm/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "179xcinfc35xgk0bf9y58kwxzymzk7c1p58w6khmqfiqvb91j3r8";
> +  };
> +
> +  doCheck = false;

no tests included in GitHub. OK.
