From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Mon, 08 Jun 2020 10:38:22 +0000
Message-ID: <88577.rc436604198@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436596381@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436596381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436604198
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,104 @@
> [...]
> +      sway-unwrapped.meta.maintainers
> +      evils
> +    ];
> +  };
> +};
> +
> +
> +inactive-windows-transparency = python3Packages.buildPythonPackage rec {

i'm not seeing a difference in `result/nix-support/propagated-build-inputs` with this change in this case
since i don't actually know the difference i'll take it as best practice
