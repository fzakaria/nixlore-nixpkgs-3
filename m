From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HTTPS urls
Date: Mon, 22 Apr 2019 18:49:19 +0000
Message-ID: <60010.rc277392252@nixpkgs.nixlore.dev>
In-Reply-To: <60010.rc277383764@nixpkgs.nixlore.dev>
References: <60010@nixpkgs.nixlore.dev> <60010.rc277383764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60010#discussion_r277392252
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -320,26 +320,26 @@ rec {
> [...]
>        })
>      ];
>  
>      propagatedBuildInputs = [ zest ];
>  
>      meta = with stdenv.lib; {
> -      homepage = http://www2.cs.tum.edu/projects/cup/eclipse.php;
> +      homepage = https://www2.cs.tum.edu/projects/cup/eclipse.php;

hmmm, how did I miss that? Seems like they support HTTPS but have different content there.
