From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] station: init at 1.51.1
Date: Thu, 19 Sep 2019 11:54:16 +0000
Message-ID: <69007.rc326132408@nixpkgs.nixlore.dev>
In-Reply-To: <69007.patch.ee3521bbdc8d@nixpkgs.nixlore.dev>
References: <69007@nixpkgs.nixlore.dev> <69007.patch.ee3521bbdc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69007#discussion_r326132408
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3493,6 +3493,12 @@
>      github = "Lassulus";
>      name = "Lassulus";
>    };
> +  lattfein = {

Do you mind splitting this change into a separate commit please?
