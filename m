From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/fixed-points.nix: add an example for extends
Date: Wed, 21 Nov 2018 16:41:51 +0000
Message-ID: <50532.rc235462660@nixpkgs.nixlore.dev>
In-Reply-To: <50532.rc235214933@nixpkgs.nixlore.dev>
References: <50532@nixpkgs.nixlore.dev> <50532.rc235214933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50532#discussion_r235462660
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -41,6 +41,13 @@ rec {
>    # think of it as an infix operator `g extends f` that mimics the syntax from
>    # Java. It may seem counter-intuitive to have the "base class" as the second
>    # argument, but it's nice this way if several uses of `extends` are cascaded.
> +  #

g is defined in the text above the context
