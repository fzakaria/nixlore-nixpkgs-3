From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Fri, 09 Dec 2016 13:08:43 +0000
Message-ID: <21010.rc91712669@nixpkgs.nixlore.dev>
In-Reply-To: <21010.rc91669711@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev> <21010.rc91669711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#discussion_r91712669
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1550,6 +1550,7 @@ in
>  
>    emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
>  
> +  endlessSky = callPackage ../games/endless-sky { };

Fixed, thanks for the feedback!
