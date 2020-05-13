From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 13 May 2020 08:12:29 +0000
Message-ID: <84122.rc424253065@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r424253065
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/deprecated.nix b/lib/deprecated.nix
> @@ -46,118 +50,157 @@ rec {
> [...]
> +                        let val = (getValue attrSet argList y); in
> +                        (val != null) && (val != false))
> +                      (tail x)
> +                  )
> +              )))
> +          condList
> +        )
> +    );

What is the correct format with this syntax?
