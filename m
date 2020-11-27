From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Fri, 27 Nov 2020 09:35:52 +0000
Message-ID: <73564.rc531483889@nixpkgs.nixlore.dev>
In-Reply-To: <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r531483889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25557,4 +25557,5 @@ in
>  
>    gortr = callPackage ../servers/gortr {};
>  
> +  hyperspace = callPackage ../applications/misc/hyperspace { };

Please don't add it at the end but under a fitting headline and alphabetically sorted.
