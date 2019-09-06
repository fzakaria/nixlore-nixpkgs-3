From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Fri, 06 Sep 2019 21:31:24 +0000
Message-ID: <66645.rc321917581@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc316786825@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc316786825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r321917581
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1608,6 +1608,11 @@ in {
>  
>    dugong = callPackage ../development/python-modules/dugong {};
>  
> +  easysnmp = callPackage ../development/python-modules/easysnmp {
> +    openssl = pkgs.openssl;

Rebased on master again. I'd like to do whatever we need to do to get this merged. Sounds like there's disagreement on which way to go, so we need an authoritative decision.
