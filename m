From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Tue, 24 Sep 2019 02:41:44 +0000
Message-ID: <34250.rc327405727@nixpkgs.nixlore.dev>
In-Reply-To: <34250.rc327047916@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev> <34250.rc327047916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#discussion_r327405727
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1900,6 +1900,8 @@ in {
>  
>    eth-utils = callPackage ../development/python-modules/eth-utils { };
>  
> +  impacket = callPackage ../development/python-modules/impacket { };

Leftover from py-wmi-client, ref #69336

I'll clean this up.
