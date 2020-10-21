From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 21 Oct 2020 03:59:09 +0000
Message-ID: <85810.rc508975113@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc414780609@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc414780609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r508975113
X-GitHub-Login: jonringer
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

please add comment that there are no tests
