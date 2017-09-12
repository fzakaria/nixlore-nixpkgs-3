From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tools/system/supervise: init at 1.0.0
Date: Tue, 12 Sep 2017 16:54:18 +0000
Message-ID: <29091.rc138407085@nixpkgs.nixlore.dev>
In-Reply-To: <29091.rc138272681@nixpkgs.nixlore.dev>
References: <29091@nixpkgs.nixlore.dev> <29091.rc138272681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29091#discussion_r138407085
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An API for running processes safely and securely";
> +    homepage = https://github.com/catern/supervise;
> +    license = with lib.licenses; [ lgpl3 ];

Sure. I will add myself to the maintainers list.
