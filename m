From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: 0.7.0-alpha -> 2019-06-09
Date: Thu, 18 Jul 2019 11:11:13 +0000
Message-ID: <64587.rc304860814@nixpkgs.nixlore.dev>
In-Reply-To: <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
References: <64587@nixpkgs.nixlore.dev> <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64587#discussion_r304860814
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -1,102 +1,72 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "GrimKriegor";
> -    repo = "TES3MP-deploy";
> -    rev = "1dd78a3e2cf9f4fe85bf7ca9c393251968a9c325";
> -    sha256 = "1bp9c4kds9q0xhbn4sxb7n0f6rvb45gzx7ljdgc56wz4j5rfi3xn";
> +    owner = "TES3MP";
> +    repo = "openmw-tes3mp";
> +    rev = "01804af100785bc2c162d568258d9662012627a3";

Comment that this one is latest in branch 0.7.0.
