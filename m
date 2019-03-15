From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.google-auth-oauthlib: init at 0.2.0
Date: Fri, 15 Mar 2019 20:43:36 +0000
Message-ID: <57705.rc266140542@nixpkgs.nixlore.dev>
In-Reply-To: <57705.rc266092658@nixpkgs.nixlore.dev>
References: <57705@nixpkgs.nixlore.dev> <57705.rc266092658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57705#discussion_r266140542
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2696,6 +2696,7 @@ in {
>    googleapis_common_protos = callPackage ../development/python-modules/googleapis_common_protos { };
>  
>    google-auth-httplib2 = callPackage ../development/python-modules/google-auth-httplib2 { };
> +  google-auth-oauthlib = callPackage ../development/python-modules/google-auth-oauthlib { };

Sorry, should have figured from looking at all the other ones.
