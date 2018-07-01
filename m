From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Sun, 01 Jul 2018 15:19:05 +0000
Message-ID: <42824.rc199352650@nixpkgs.nixlore.dev>
In-Reply-To: <42824.rc199350481@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev> <42824.rc199350481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#discussion_r199352650
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  name = "libfive-${version}";
> +  version = "755f7fed";
> +
> +  src = fetchFromGitHub {
> +    owner  = "libfive";
> +    repo   = "libfive";
> +    rev    = "${version}";
> +    sha256 = "1cjvmfsjbc3k5zfp22zccmjx0b2rmm2a0vm555f3bqj81yw9v7ps";

Weird, I must have been distracted when building this...
