From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.4.0.1 -> 8.8.76.61628
Date: Sat, 14 Oct 2017 13:59:15 +0000
Message-ID: <30351.rc144694674@nixpkgs.nixlore.dev>
In-Reply-To: <30351.rc144638715@nixpkgs.nixlore.dev>
References: <30351@nixpkgs.nixlore.dev> <30351.rc144638715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30351#discussion_r144694674
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -4,7 +4,7 @@
>  
>  let
>  
> -  version = "5.4.0.1";
> +  version = "8.8.76.61628";

Hmm, arch is using the [same](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=skypeforlinux-bin). But you are right, it is still beta. Does this mean you want me to rename the package as "skypeforlinux-unstable"?
