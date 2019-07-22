From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Mon, 22 Jul 2019 08:52:21 +0000
Message-ID: <65234.rc305736410@nixpkgs.nixlore.dev>
In-Reply-To: <65234.rc305732510@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev> <65234.rc305732510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#discussion_r305736410
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "Diofant";
> +    sha256 = "0qjg0mmz2cqxryr610mppx3virf1gslzrsk24304502588z53v8w";
> +  };
> +
> +  checkInputs = [ glibcLocales pytestrunner ];

It doesn't compile without this.
