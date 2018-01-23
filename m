From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:50:41 +0000
Message-ID: <34188.rc163306633@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc163295765@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc163295765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r163306633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11954,6 +11954,8 @@ with pkgs;
>  
>    hiawatha = callPackage ../servers/http/hiawatha {};
>  
> +  home-assistant = python3Packages.callPackage ../servers/home-assistant { };

I know, but I hope that home-assistant will just work with the standard python package set in the future.
