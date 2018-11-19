From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Mon, 19 Nov 2018 10:54:41 +0000
Message-ID: <49290.rc234573982@nixpkgs.nixlore.dev>
In-Reply-To: <49290@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#discussion_r234573982
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -243,6 +243,43 @@ rec {
>        merge = mergeOneOption;
>      };
>  
> +    posix = {

IMHO these `posix` types should be a separate PR. At first glance, they strike me as a bit overengineered and not really necessary to the writers stuff.
