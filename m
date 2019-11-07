From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: npyscreen: init at 4.10.5
Date: Thu, 07 Nov 2019 06:36:41 +0000
Message-ID: <72948.rc343494751@nixpkgs.nixlore.dev>
In-Reply-To: <72948.patch.76f6b6b15abb@nixpkgs.nixlore.dev>
References: <72948@nixpkgs.nixlore.dev> <72948.patch.76f6b6b15abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72948#discussion_r343494751
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/npyscreen/default.nix b/pkgs/development/python-modules/npyscreen/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://npyscreen.readthedocs.io/";
> +    description = "python widget library and application framework for programming terminal or console applications";
> +    license = licenses.bsd3;

```suggestion
    license = licenses.bsd2;
```

https://bitbucket.org/npcole/npyscreen/src/default/LICENCE
