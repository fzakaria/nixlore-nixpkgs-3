From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add csfml package
Date: Sat, 23 Dec 2017 20:58:13 +0000
Message-ID: <33000.rc158589160@nixpkgs.nixlore.dev>
In-Reply-To: <33000.rc158578357@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev> <33000.rc158578357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000#discussion_r158589160
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10826,6 +10826,7 @@ with pkgs;
>    simp_le = callPackage ../tools/admin/simp_le { };
>  
>    sfml = callPackage ../development/libraries/sfml { };
> +  csfml = callPackage ../development/libraries/csfml { };

I figure it's a good idea to group these together because `csfml` is just a binding for `sfml`, much like `cppzmq` and `czmq` for `zeromq`. I can definitely make this change if it's a strong preference though.
