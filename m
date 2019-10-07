From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: mark some broken stuff as broken (WIP)
Date: Mon, 07 Oct 2019 15:37:21 +0000
Message-ID: <70643.rc332090767@nixpkgs.nixlore.dev>
In-Reply-To: <70643.patch.d6e6ea6f8324@nixpkgs.nixlore.dev>
References: <70643@nixpkgs.nixlore.dev> <70643.patch.d6e6ea6f8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70643#discussion_r332090767
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
> @@ -46895,6 +46895,7 @@ in
>        description = "Microsoft Azure Cross Platform Command Line tool";
>        homepage = https://github.com/Azure/azure-xplat-cli;
>        license = "Apache-2.0";
> +      broken = true;

this is generated with node2nix and you're not supposed to edit
