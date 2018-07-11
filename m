From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Wed, 11 Jul 2018 22:56:48 +0000
Message-ID: <43159.rc201864824@nixpkgs.nixlore.dev>
In-Reply-To: <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev> <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#discussion_r201864824
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -1,74 +1,62 @@
> [...]
> -  version = "0.91";
>  
>    src = fetchFromGitHub {
>      owner = "baldurk";
>      repo = "renderdoc";
> -    rev = "2d8b2cf818746b6a2add54e2fef449398816a40c";
> -    sha256 = "07yc3fk7j2nqmrhc4dm3v2pgbc37scd7d28nlzk6v0hw99zck8k0";
> +    rev = "v1.0";

`v${version}`
