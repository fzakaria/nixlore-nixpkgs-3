From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Wed, 08 Apr 2020 17:46:57 +0000
Message-ID: <84739.rc405703491@nixpkgs.nixlore.dev>
In-Reply-To: <84739.rc405685508@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev> <84739.rc405685508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#discussion_r405703491
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +	pname = "dasm";
> +	version = "2.20.13";
> +
> +	src = fetchFromGitHub {
> +		owner = "dasm-assembler";
> +		repo = "dasm";
> +		rev = "38c66afbb1773844c8e1bfedc1411d5863edcc49";

Ah of course. Forgot I could refer to tags on github like that, Makes sense cus they're git refs. Thanks.
