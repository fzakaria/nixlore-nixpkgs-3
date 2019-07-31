From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-vipaccess: init at 0.10.3
Date: Wed, 31 Jul 2019 05:15:47 +0000
Message-ID: <65570.rc309041539@nixpkgs.nixlore.dev>
In-Reply-To: <65570.patch.7dfa1f842e6c@nixpkgs.nixlore.dev>
References: <65570@nixpkgs.nixlore.dev> <65570.patch.7dfa1f842e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65570#discussion_r309041539
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oath/default.nix b/pkgs/development/python-modules/oath/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1xqgcqgx6aa0j21hwsdb3aqpqhviwj756bcqjjjcm1h1aij11p6m";
> +  };
> +
> +  meta = {
> +    description = "Python implementation of the three main OATH specifications: HOTP, TOTP and OCRA";
> +    homepage = "https://github.com/bdauvergne/python-oath";
> +    license = stdenv.lib.licenses.bsd3;

```suggestion
    license = licenses.bsd3;
```
