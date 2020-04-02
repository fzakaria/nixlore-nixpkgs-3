From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Thu, 02 Apr 2020 12:19:40 +0000
Message-ID: <83279.rc402268535@nixpkgs.nixlore.dev>
In-Reply-To: <83279.rc400946729@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev> <83279.rc400946729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#discussion_r402268535
X-GitHub-Login: flokli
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

yeah, it didn't work anymore as the list of providers now contains the organization as well.
I prefixed all providers in the blacklist with the organization, now they get filtered out again.

In addition, we now support blacklisting from other organizations too :-)
