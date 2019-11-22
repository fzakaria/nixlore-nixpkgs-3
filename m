From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:15:18 +0000
Message-ID: <66254.rc349547166@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.30f8203dd5e8@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.30f8203dd5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349547166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscreenshot/default.nix b/pkgs/development/python-modules/pyscreenshot/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  # recursive dependency on pyvirtualdisplay
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "python screenshot";
> +    homepage = https://github.com/ponty/pyscreenshot;

```suggestion
    homepage = "https://github.com/ponty/pyscreenshot";
```
