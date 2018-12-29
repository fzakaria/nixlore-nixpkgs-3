From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sat, 29 Dec 2018 15:23:36 +0000
Message-ID: <52989.rc244496711@nixpkgs.nixlore.dev>
In-Reply-To: <52989.patch.844cb82864d2@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.patch.844cb82864d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244496711
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23275,4 +23275,6 @@ in
>    newlibCross = callPackage ../development/misc/newlib {
>      stdenv = crossLibcStdenv;
>    };
> +
> +  frogatto = callPackage ../games/frogatto { };

We try to keep this quasi-alphabetically sorted. 
So this needs to be around other `f's` under the `#### APPLICATIONS` comment.
