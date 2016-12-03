From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_basho_R16: B03-1 -> B02-8
Date: Sat, 03 Dec 2016 20:30:04 +0000
Message-ID: <20860.rc90764390@nixpkgs.nixlore.dev>
In-Reply-To: <20860.patch.d331e538c2d1@nixpkgs.nixlore.dev>
References: <20860@nixpkgs.nixlore.dev> <20860.patch.d331e538c2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20860#discussion_r90764390
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R16B02-8-basho.nix b/pkgs/development/interpreters/erlang/R16B02-8-basho.nix
> @@ -12,12 +12,13 @@ with stdenv.lib;
> [...]
> -  version = "16B03-1";
> +  version = "16B02";
>  
> -  src = fetchgit {
> -    url = "https://github.com/basho/otp";
> -    rev = "cb3a485894e493ad172db2749129e613fe52713a";
> -    sha256 = "0xn28cxlq0ya1aww9q14rg8jf3x2flwxrz6wdnpb0l2h2dasr655";
> +  src = fetchFromGitHub {

👍
