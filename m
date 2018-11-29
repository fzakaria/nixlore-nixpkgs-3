From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Thu, 29 Nov 2018 15:50:18 +0000
Message-ID: <50957.rc237543043@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r237543043
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither/default.nix b/pkgs/development/python-modules/slither/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +      Slither is a Solidity static analysis framework written in Python 3. It
> +      runs a suite of vulnerability detectors, prints visual information about
> +      contract details, and provides an API to easily write custom analyses.
> +    '';
> +    homepage = https://github.com/trailofbits/slither;
> +    license = licenses.agpl3;
> +    maintainers = maintainers.asymmetric;

```suggestion
    maintainers =  [ maintainers.asymmetric ];
```
That's why the check is failing.
