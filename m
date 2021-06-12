From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Sat, 12 Jun 2021 19:12:07 +0000
Message-ID: <84989.rc650425345@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r650425345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -17,16 +26,35 @@ buildPythonPackage rec {
> [...]
>      description = "A modified version of Supybot, an IRC bot";
>      homepage = "https://github.com/ProgVal/Limnoria";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ goibhniu ];
> +    broken = stdenv.isDarwin;
>    };
>  
>  }

```suggestion
  };
}
```
