From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: multiple fixes
Date: Thu, 21 Mar 2019 12:25:26 +0000
Message-ID: <58035.rc267732530@nixpkgs.nixlore.dev>
In-Reply-To: <58035.patch.d716cad907e2@nixpkgs.nixlore.dev>
References: <58035@nixpkgs.nixlore.dev> <58035.patch.d716cad907e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58035#discussion_r267732530
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/retry/default.nix b/pkgs/development/python-modules/retry/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  checkInputs = [
> +    mock
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    py.test

```suggestion
    pytest
```

that's the old command
