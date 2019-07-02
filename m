From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Tue, 02 Jul 2019 19:04:42 +0000
Message-ID: <64156.rc299638973@nixpkgs.nixlore.dev>
In-Reply-To: <64156.patch.7fa534a4e148@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev> <64156.patch.7fa534a4e148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#discussion_r299638973
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/orcania/default.nix b/pkgs/development/libraries/orcania/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "babelouest";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "11ihbfm7qbqf55wdi7azqx75ggd3l0n8ybyq2ikidffvmg13l4g9";
> +  };
> +
> +  nativeBuildInputs = [

That statement fits in one line
