From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: init v3.2.0
Date: Sat, 13 Oct 2018 11:16:39 +0000
Message-ID: <48030.rc224957196@nixpkgs.nixlore.dev>
In-Reply-To: <48030.patch.54d305cb7c95@nixpkgs.nixlore.dev>
References: <48030@nixpkgs.nixlore.dev> <48030.patch.54d305cb7c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48030#discussion_r224957196
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
> @@ -4401,7 +4410,7 @@ let
>        packageName = "bl";
>        version = "1.0.3";
>        src = fetchurl {
> -        url = "https://registry.npmjs.org/bl/-/bl-1.0.3.tgz";
> +        url = "http://registry.npmjs.org/bl/-/bl-1.0.3.tgz";

and here... (and a number after this too.)
