From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flask: init at 0.15.0
Date: Thu, 11 Jul 2019 12:31:26 +0000
Message-ID: <62665.rc302516078@nixpkgs.nixlore.dev>
In-Reply-To: <62665.rc291691333@nixpkgs.nixlore.dev>
References: <62665@nixpkgs.nixlore.dev> <62665.rc291691333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62665#discussion_r302516078
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0jdzrib94vwfpl8524h34aqzqndh3h4xn706v32xh412c8dphx6q";
> +  };
> +
> +  doCheck = true;
> +
> +  propagatedBuildInputs = [
> +    pytest
> +    flask

Yes, all dependencies that are needed should be explicitly added. Especially if they're in the `requriements*`.
