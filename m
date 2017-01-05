From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin-osd: 0.1.0 -> 0.2.0
Date: Thu, 05 Jan 2017 11:55:33 +0000
Message-ID: <21655.rc94755744@nixpkgs.nixlore.dev>
In-Reply-To: <21655.patch.1e44d281bd2f@nixpkgs.nixlore.dev>
References: <21655@nixpkgs.nixlore.dev> <21655.patch.1e44d281bd2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21655#discussion_r94755744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
> @@ -2,21 +2,19 @@
>  , autoreconfHook } :
>  
>  stdenv.mkDerivation rec {
> -  name = "pidgin-osd-0.1.0";
> +  name = "pidgin-osd-0.2.0";
>    src = fetchurl {

We usually use fetchFromGitHub here.
