From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rambox: 0.6.1 -> 0.6.2
Date: Mon, 12 Nov 2018 17:43:36 +0000
Message-ID: <50262.rc232752412@nixpkgs.nixlore.dev>
In-Reply-To: <50262.rc232611387@nixpkgs.nixlore.dev>
References: <50262@nixpkgs.nixlore.dev> <50262.rc232611387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50262#discussion_r232752412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      inherit src;
>  
>      nodejs = nodejs-8_x;
> -    sha256 = "0hbw47653wh159c34f0rlj3p7xy0lvsyp0wh2hl35kv3fnsfbbm0";
> +    sha256 = "0mg1ilz65qyxgh5zg1f8fhx7ygz10w8ifamflpwbk8mrvqpkjlvr";

Oh no, not good if those things happen: @yegortimoshenko 
It should really not depend on the node version.
