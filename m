From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.vidstab: init at 0.1.5
Date: Wed, 10 Oct 2018 15:17:10 +0000
Message-ID: <48141.rc224122944@nixpkgs.nixlore.dev>
In-Reply-To: <48141.rc223962340@nixpkgs.nixlore.dev>
References: <48141@nixpkgs.nixlore.dev> <48141.rc223962340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48141#discussion_r224122944
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -372,6 +372,8 @@ in {
>  
>    oauthenticator = callPackage ../development/python-modules/oauthenticator { };
>  
> +  imutils = callPackage ../development/python-modules/imutils { };

Fixed.
