From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Tue, 24 Mar 2020 12:06:52 +0000
Message-ID: <83279.rc397102521@nixpkgs.nixlore.dev>
In-Reply-To: <83279.patch.9f270c6491db@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev> <83279.patch.9f270c6491db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#discussion_r397102521
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
> @@ -600,13 +744,13 @@
>        version = "1.5.0";
>        sha256  = "0yhv9ahj6ajspgnl2f77gpyd6klq44dyl74lvl10bx6yy56abi2m";
>      };
> -  random =

it looks like a bunch of providers are missing, mostly the old ones
