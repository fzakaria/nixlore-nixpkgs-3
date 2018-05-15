From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Tue, 15 May 2018 13:05:00 +0000
Message-ID: <39603.rc188277968@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc186256049@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc186256049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r188277968
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -637,6 +637,11 @@ with pkgs;
>  
>    genymotion = callPackage ../development/mobile/genymotion { };
>  
> +  gams = callPackage ../tools/misc/gams {
> +    license = config.gams.license or null;
> +    optgams = config.gams.optgams or null;

awesome
