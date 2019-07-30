From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-vipaccess: init at 0.10.3
Date: Tue, 30 Jul 2019 10:58:35 +0000
Message-ID: <65570.rc308659307@nixpkgs.nixlore.dev>
In-Reply-To: <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
References: <65570@nixpkgs.nixlore.dev> <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65570#discussion_r308659307
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [
> +    lxml
> +    oath
> +    pycryptodome
> +    requests
> +  ];
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
