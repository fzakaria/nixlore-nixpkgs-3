From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: init 0.2.3
Date: Sat, 07 Jul 2018 21:24:32 +0000
Message-ID: <43096.rc200822476@nixpkgs.nixlore.dev>
In-Reply-To: <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
References: <43096@nixpkgs.nixlore.dev> <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43096#discussion_r200822476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1b9frrwhcvay3alhn0d02jccc2qlbij1732hzq9nhwnr4kvsvxx7";
> +  };
> +
> +  hts-nim = fetchFromGitHub {
> +    owner = "brentp";
> +    repo = "hts-nim";
> +    rev = "9cd83e3";

Use either a full git hash or a tag here instead
