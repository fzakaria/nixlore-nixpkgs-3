From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Tue, 25 Apr 2017 11:13:27 +0000
Message-ID: <24476.rc113166826@nixpkgs.nixlore.dev>
In-Reply-To: <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r113166826
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -1,42 +1,72 @@
>  # verifies:
>  #   1. nginx generates config file with shared http context definitions above
>  #      generated virtual hosts config.
> +#   2. configuration reload works and nginx keeps running with old confi on

typo `confi`
