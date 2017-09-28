From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpl: init at 1.5.6
Date: Thu, 28 Sep 2017 10:44:14 +0000
Message-ID: <29894.rc141584701@nixpkgs.nixlore.dev>
In-Reply-To: <29894.patch.2a33aab60de1@nixpkgs.nixlore.dev>
References: <29894@nixpkgs.nixlore.dev> <29894.patch.2a33aab60de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29894#discussion_r141584701
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # Tests not included in pip package.
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner="kcoyner";
> +    repo="rpl";
> +    rev="v${version}";

Really nitpicky so sorry, but spaces around `=` for these?
