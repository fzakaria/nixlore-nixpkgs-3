From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:08:44 +0000
Message-ID: <73074.rc346002281@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346002281
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openid/default.nix b/pkgs/development/python-modules/python-openid/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # most tests require network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "OpenID support for servers and consumers";
> +    homepage = https://github.com/openid/python-openid;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ costrouc ];

should probably remove costrouc as a maintainer
