From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 14:56:32 +0000
Message-ID: <46524.rc216701186@nixpkgs.nixlore.dev>
In-Reply-To: <46524.patch.9dac72636d56@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.patch.9dac72636d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216701186
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -125,9 +125,9 @@ in {
> [...]
>    };
>  
> -  openssl_1_1_0 = common {
> -    version = "1.1.0i";
> -    sha256 = "16fgaf113p6s5ixw227sycvihh3zx6f6rf0hvjjhxk68m12cigzb";
> +  openssl_1_1_1 = common {
> +    version = "1.1.1";
> +    sha256 = "0gbab2fjgms1kx5xjvqx8bxhr98k4r8l2fa8vw7kvh491xd8fdi8";

Here is the actual upgrade.
