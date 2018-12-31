From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings3d: 1.5.4 -> 2.2.1
Date: Mon, 31 Dec 2018 15:14:01 +0000
Message-ID: <53078.rc244593160@nixpkgs.nixlore.dev>
In-Reply-To: <53078.rc244550141@nixpkgs.nixlore.dev>
References: <53078@nixpkgs.nixlore.dev> <53078.rc244550141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53078#discussion_r244593160
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9649,8 +9649,6 @@ in
>  
>    epoxy = callPackage ../development/libraries/epoxy {};
>  
> -  esdl = callPackage ../development/libraries/esdl { };

I do not know where to put the throw and what to show as error.

If anyone is refereing to this package then he finds that it was removed and knows he needs to get it from older version. What is generally strategy about removing packages from NixPkgs?

The Esdl has last been touched ~6 years ago... only supports prehistoric version of SDL and Erlang.
