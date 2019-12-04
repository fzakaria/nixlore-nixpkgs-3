From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 2019-09-03 -> 2019-11-17
Date: Wed, 04 Dec 2019 21:40:31 +0000
Message-ID: <74646.rc353997815@nixpkgs.nixlore.dev>
In-Reply-To: <74646.rc352218759@nixpkgs.nixlore.dev>
References: <74646@nixpkgs.nixlore.dev> <74646.rc352218759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74646#discussion_r353997815
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-whatsapp/default.nix b/pkgs/servers/mautrix-whatsapp/default.nix
> @@ -1,17 +1,19 @@
>  { stdenv, buildGoModule, fetchFromGitHub }:
>  
>  buildGoModule {
> -  pname = "mautrix-unstable";
> -  version = "2019-09-03";
> +  pname = "mautrix-whatsapp-unstable";
> +  version = "2019-11-17";

AFAICS `-unstable` should be a part of unstable, see https://github.com/NixOS/nixpkgs/issues/68531 and https://github.com/NixOS/nixpkgs/issues/68518.
