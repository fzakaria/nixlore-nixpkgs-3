From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.4.0.1 -> 8.8.76.61628
Date: Mon, 16 Oct 2017 08:22:03 +0000
Message-ID: <30351.rc144781231@nixpkgs.nixlore.dev>
In-Reply-To: <30351.rc144638715@nixpkgs.nixlore.dev>
References: <30351@nixpkgs.nixlore.dev> <30351.rc144638715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30351#discussion_r144781231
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

Ohh, I see what I have done wrong... I tried with nix-env and that does not use my nixpkg checkout :/ That tried to install 5.3.0.1 and that did not worked.
