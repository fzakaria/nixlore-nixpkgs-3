From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countdown: init at 1.0.0
Date: Fri, 26 Jul 2019 10:56:52 +0000
Message-ID: <65411.rc307692980@nixpkgs.nixlore.dev>
In-Reply-To: <65411.patch.8bbfbfb7eee5@nixpkgs.nixlore.dev>
References: <65411@nixpkgs.nixlore.dev> <65411.patch.8bbfbfb7eee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65411#discussion_r307692980
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/countdown/default.nix b/pkgs/applications/misc/countdown/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/antonmedv/countdown;
> +    description = "Terminal countdown timer";
> +    maintainers = with maintainers; [ ];

Are you sure you don't want to add yourself as a maintainer of this package?
