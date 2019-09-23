From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Mon, 23 Sep 2019 10:42:04 +0000
Message-ID: <34250.rc327047916@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#discussion_r327047916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1900,6 +1900,8 @@ in {
>  
>    eth-utils = callPackage ../development/python-modules/eth-utils { };
>  
> +  impacket = callPackage ../development/python-modules/impacket { };

Is this required for `sensu-check-wmiplus`?
