From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Wed, 18 Mar 2020 03:43:46 +0000
Message-ID: <82751.rc394091202@nixpkgs.nixlore.dev>
In-Reply-To: <82751.rc393886241@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.rc393886241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r394091202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -407,13 +413,16 @@ rec {
>        };
>      defsFinal = defsFinal'.values;
>  
> +    invalidDefinitionExceptionOrNull =

Found an imo better way to do this instead, which I'm now using for both changes here
