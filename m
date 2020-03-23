From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opuslib: init at 3.0.3
Date: Mon, 23 Mar 2020 17:03:10 +0000
Message-ID: <83221.rc396609484@nixpkgs.nixlore.dev>
In-Reply-To: <83221.rc396591685@nixpkgs.nixlore.dev>
References: <83221@nixpkgs.nixlore.dev> <83221.rc396591685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83221#discussion_r396609484
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4629,6 +4629,8 @@ in {
>  
>    omegaconf = callPackage ../development/python-modules/omegaconf { };
>  
> +  opuslib = disabledIf (!isPy3k) (callPackage ../development/python-modules/opuslib { });

thanks for the advice
