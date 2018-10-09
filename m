From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: 2017-12-27 -> 0.4.1
Date: Tue, 09 Oct 2018 22:32:36 +0000
Message-ID: <48077.rc223885647@nixpkgs.nixlore.dev>
In-Reply-To: <48077.patch.0ad87d7ae0b1@nixpkgs.nixlore.dev>
References: <48077@nixpkgs.nixlore.dev> <48077.patch.0ad87d7ae0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48077#discussion_r223885647
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
> @@ -2,13 +2,14 @@
>  
>  with stdenv.lib;
>  stdenv.mkDerivation rec {
> -  name = "bitlbee-discord-2017-12-27";
> +  name = "bitlbee-discord-${version}";

I recently stopped using bitlbee, in you are interested in skype as well: https://github.com/Mic92/nur-packages/blob/master/pkgs/purple-skypeweb/default.nix#L9
