From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 18:55:39 +0000
Message-ID: <31129.rc148629132@nixpkgs.nixlore.dev>
In-Reply-To: <31129.rc148616508@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev> <31129.rc148616508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#discussion_r148629132
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -4,7 +4,7 @@
>  
>  let
>  
> -  version = "5.5.0.1";
> +  version = "8.10.76.2";

Jokes aside, just a few days after the release Debian [says](https://wiki.debian.org/skype#Frequently_Ask_Questions_.28F.A.Q..29_for_Stretch_64_bits) that the blank screen affects multiple users, and Microsoft explains on the linked page that this happens on CPUs without SSSE3 and they are going to fix it and that in the meantime users should stay on 5.5. So adding skypeforlinux 8 as `skypeforlinux8` is fine, but replacing 5.5 is not.
