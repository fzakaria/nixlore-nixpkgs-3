From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iapws: init at 1.4
Date: Wed, 28 Aug 2019 17:15:21 +0000
Message-ID: <67620.rc318697585@nixpkgs.nixlore.dev>
In-Reply-To: <67620.patch.30b887e791c6@nixpkgs.nixlore.dev>
References: <67620@nixpkgs.nixlore.dev> <67620.patch.30b887e791c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67620#discussion_r318697585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iapws/default.nix b/pkgs/development/python-modules/iapws/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Python implementation of standard from IAPWS";
> +    homepage = "https://github.com/jjgomera/iapws";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ dawidsowa ];
> +  };
> +

```suggestion
```
