From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Fri, 09 Feb 2018 17:41:15 +0000
Message-ID: <34681.rc167296673@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r167296673
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11167,7 +11169,7 @@ with pkgs;
>    strigi = callPackage ../development/libraries/strigi { clucene_core = clucene_core_2; };
>  
>    subdl = callPackage ../applications/video/subdl { };
> -

Please remove this space, too.
