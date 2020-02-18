From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Tue, 18 Feb 2020 17:34:22 +0000
Message-ID: <73723.rc380826613@nixpkgs.nixlore.dev>
In-Reply-To: <73723.rc380825958@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.rc380825958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r380826613
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sycl-info/default.nix b/pkgs/development/libraries/sycl-info/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, lyra
> +, nlohmann_json
> +, ronn
> +, doctest
> +}:
> +
> +let
> +in

:man_facepalming: oops, fixed.
