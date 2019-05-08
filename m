From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jo: 1.1 -> 1.2
Date: Wed, 08 May 2019 06:22:01 +0000
Message-ID: <61040.rc281927352@nixpkgs.nixlore.dev>
In-Reply-To: <61040.patch.3de0aae69c86@nixpkgs.nixlore.dev>
References: <61040@nixpkgs.nixlore.dev> <61040.patch.3de0aae69c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61040#discussion_r281927352
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jo/default.nix b/pkgs/development/tools/jo/default.nix
> @@ -1,15 +1,14 @@
> [...]
> -    owner = "jpmens";
> -    repo = "jo";
> -
> -    rev = "v${version}";
> -    sha256="1gn9fa37mfb85dfjznyfgciibf142kp0gisc2l2pnz0zrakbvvy3";
> +    owner  = "jpmens";
> +    repo   = "jo";
> +    rev    = version;

also alignment here
