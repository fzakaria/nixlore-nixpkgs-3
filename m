From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 18:08:40 +0000
Message-ID: <31129.rc148616508@nixpkgs.nixlore.dev>
In-Reply-To: <31129.patch.53706b892a1e@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev> <31129.patch.53706b892a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#discussion_r148616508
X-GitHub-Login: Mic92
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

I think it is time to add a note regarding 8.x is unstable. Every now and then somebody tries to update it.
