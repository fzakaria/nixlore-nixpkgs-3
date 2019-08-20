From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: Init at 2019-07-29
Date: Tue, 20 Aug 2019 21:14:51 +0000
Message-ID: <66892.rc315906467@nixpkgs.nixlore.dev>
In-Reply-To: <66892.patch.4d30eb6e7e97@nixpkgs.nixlore.dev>
References: <66892@nixpkgs.nixlore.dev> <66892.patch.4d30eb6e7e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66892#discussion_r315906467
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildGoModule rec {
> +  name = "gofumpt-${version}";
> +  version = "2019-07-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "mvdan";
> +    repo = "gofumpt";

`repo = pname;`
