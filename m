From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Fri, 18 Jan 2019 09:52:12 +0000
Message-ID: <54231.rc248982769@nixpkgs.nixlore.dev>
In-Reply-To: <54231.patch.16587d45c2c7@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.patch.16587d45c2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r248982769
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +  LC_ALL = "en_US.UTF-8";
> +
> +  propagatedBuildInputs = [
> +    regex
> +  ];
> +
> +  # Tests pass, but test cleanup is broken.

Please elaborate? Usually we can possibly fix this during review.
