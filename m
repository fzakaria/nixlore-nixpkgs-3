From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Thu, 31 Jan 2019 09:06:33 +0000
Message-ID: <54976.rc252583114@nixpkgs.nixlore.dev>
In-Reply-To: <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev> <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#discussion_r252583114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ azure-common msrest msrestazure ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "This is the Microsoft Azure Key Vault Client Library";

```suggestion
    description = "Microsoft Azure Key Vault Client Library";
```
