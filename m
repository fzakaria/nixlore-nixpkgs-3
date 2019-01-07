From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 22:42:12 +0000
Message-ID: <53599.rc245823629@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.9f6a76b95bbc@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.9f6a76b95bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245823629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleo/default.nix b/pkgs/development/python-modules/cleo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    clikit
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/sdispater/cleo;
> +    description = "Cleo allows you to create beautiful and testable command-line interfaces";

```suggestion
    description = "Allows you to create beautiful and testable command-line interfaces";
```

We don't like to have the package name in the `description`.
