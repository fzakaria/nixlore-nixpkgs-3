From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Mon, 19 Nov 2018 21:11:19 +0000
Message-ID: <49290.rc234782824@nixpkgs.nixlore.dev>
In-Reply-To: <49290.rc234573982@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev> <49290.rc234573982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#discussion_r234782824
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -243,6 +243,43 @@ rec {
>        merge = mergeOneOption;
>      };
>  
> +    posix = {

Alright, I removed them
