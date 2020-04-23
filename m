From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.azure*: bump, azure-cli: 2.2.0 -> 2.4.0
Date: Thu, 23 Apr 2020 16:13:31 +0000
Message-ID: <85826.rc413932594@nixpkgs.nixlore.dev>
In-Reply-To: <85826.rc413540998@nixpkgs.nixlore.dev>
References: <85826@nixpkgs.nixlore.dev> <85826.rc413540998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85826#discussion_r413932594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -297,6 +311,16 @@ let
>          '';
>        });
>  
> +      knack = super.knack.overrideAttrs(oldAttrs: rec {

I'm not sure what the difference is, is it relevant if I'm just changing the src?
