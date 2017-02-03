From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Boogie: init at rev 5e42f0d
Date: Fri, 03 Feb 2017 20:48:52 +0000
Message-ID: <22400.rc99419694@nixpkgs.nixlore.dev>
In-Reply-To: <22400.rc99419479@nixpkgs.nixlore.dev>
References: <22400@nixpkgs.nixlore.dev> <22400.rc99419479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22400#discussion_r99419694
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -220,6 +220,37 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>  
>    # SOURCE PACKAGES
>  
> +  Boogie = buildDotnetPackage rec {
> +    baseName = "Boogie";

Oh, and similarly the commit message would be "dotnetPackages.Boogie: init at 2017-01-03"…
