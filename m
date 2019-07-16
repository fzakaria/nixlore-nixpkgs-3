From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:37:27 +0000
Message-ID: <64552.rc304131359@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304131359
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # https://github.com/openrazer/openrazer/pull/680
> +    (fetchpatch {
> +      url = https://github.com/openrazer/openrazer/pull/680/commits/4d7078b6af0cf7de2e4ff0986daff73706ce7eb8.patch;
> +      sha256 = "0v5bp3zw0csxr5day44gi6b38hm74hipbd7gvvain58b521br5fq";
> +      stripLen = 1;
> +    })
> +
> +    # https://github.com/openrazer/openrazer/pull/681

This seems to have been rejected, so I don't think this patch should be used.
