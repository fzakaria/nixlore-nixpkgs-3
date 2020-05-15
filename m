From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyln-client: init at 0.8.0
Date: Fri, 15 May 2020 05:13:17 +0000
Message-ID: <86882.rc425570016@nixpkgs.nixlore.dev>
In-Reply-To: <86882.patch.2f510d224da4@nixpkgs.nixlore.dev>
References: <86882@nixpkgs.nixlore.dev> <86882.patch.2f510d224da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86882#discussion_r425570016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7328,6 +7328,8 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  pyln-client = callPackage ../development/python-modules/pyln-client { };

please attempt to order this
