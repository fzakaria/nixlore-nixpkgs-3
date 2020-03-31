From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Tue, 31 Mar 2020 14:13:20 +0000
Message-ID: <83279.rc400946729@nixpkgs.nixlore.dev>
In-Reply-To: <83279.patch.9f270c6491db@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev> <83279.patch.9f270c6491db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#discussion_r400946729
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
> @@ -32,37 +48,61 @@
> [...]
> -      rev     = "v0.7.0";
> -      version = "0.7.0";
> -      sha256  = "1a7w31dvjz5498445ia4m5gd1js3k7ghz6qqfq51f2n86iafs0xq";
> +      rev     = "v0.8.0";
> +      version = "0.8.0";
> +      sha256  = "0vljhjbizxh5s8f2ki7yn6hzf5xbn5swhxmq9wpxmg7jw5z0k6ha";
> +    };
> +  azure-classic =

it looks like the blacklist is not working anymore
