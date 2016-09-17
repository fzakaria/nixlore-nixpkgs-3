From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepasshttp: init at 1.8.4.1
Date: Sat, 17 Sep 2016 17:53:25 +0000
Message-ID: <18439.rc79288793@nixpkgs.nixlore.dev>
In-Reply-To: <18439.patch.8cea704c808e@nixpkgs.nixlore.dev>
References: <18439@nixpkgs.nixlore.dev> <18439.patch.8cea704c808e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18439#discussion_r79288793
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/keepasshttp/default.nix b/pkgs/applications/misc/keepass-plugins/keepasshttp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "pfn";
> +      repo = "keepasshttp";
> +      rev = "${version}";
> +      sha256 = "1074yv0pmzdwfwkx9fh7n2igdqwsyxypv55khkyng6synbv2p2fd";
> +    };
> +
> +    meta = {

Please consider adding yourself as the maintainer of this package.
