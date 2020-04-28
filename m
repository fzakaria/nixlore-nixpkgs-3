From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.azure*: bump, azure-cli: 2.2.0 -> 2.4.0
Date: Tue, 28 Apr 2020 22:00:17 +0000
Message-ID: <85826.rc416949909@nixpkgs.nixlore.dev>
In-Reply-To: <85826.rc416926627@nixpkgs.nixlore.dev>
References: <85826@nixpkgs.nixlore.dev> <85826.rc416926627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85826#discussion_r416949909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-core/default.nix b/pkgs/development/python-modules/azure-mgmt-core/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    azure-core
> +  ];
> +
> +  pythonNamespaces = "azure.mgmt";
> +
> +  # no included

thanks!
