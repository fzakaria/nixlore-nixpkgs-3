From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: 0.5.9 -> 0.5.10
Date: Wed, 05 Jul 2017 01:39:14 +0000
Message-ID: <27132.rc125542175@nixpkgs.nixlore.dev>
In-Reply-To: <27132.patch.a4c6e02b6323@nixpkgs.nixlore.dev>
References: <27132@nixpkgs.nixlore.dev> <27132.patch.a4c6e02b6323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27132#discussion_r125542175
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -8,6 +8,17 @@ let
>  
>    version = "4.0.4";
>  
> +  runtimeDeps = [

This should probably be its own commit
