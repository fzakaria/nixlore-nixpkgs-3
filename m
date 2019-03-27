From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 02:43:51 +0000
Message-ID: <58195.rc269387774@nixpkgs.nixlore.dev>
In-Reply-To: <58195.patch.6cd77f9c04ec@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.patch.6cd77f9c04ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269387774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -81,6 +83,25 @@ let
>              ++ lib.optional (config.pulseaudio or true) libpulseaudio;
>        gtk_modules = [ libcanberra-gtk2 ];
>  
> +      enterprisePolicies = {

Why is this named `enterprisePolicies`?
