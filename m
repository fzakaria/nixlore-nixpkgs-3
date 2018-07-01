From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Sun, 01 Jul 2018 13:59:03 +0000
Message-ID: <42824.rc199350481@nixpkgs.nixlore.dev>
In-Reply-To: <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev> <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#discussion_r199350481
X-GitHub-Login: infinisil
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

Also, I get a hash mismatch, the correct one is 1ah4yw62kb2qk19ban6nv8b61fb9g8vkk5ramnp99xz3r8bjpf7c
