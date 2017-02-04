From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Boogie: init at rev 5e42f0d
Date: Sat, 04 Feb 2017 14:21:02 +0000
Message-ID: <22400.rc99467496@nixpkgs.nixlore.dev>
In-Reply-To: <22400.rc99419479@nixpkgs.nixlore.dev>
References: <22400@nixpkgs.nixlore.dev> <22400.rc99419479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22400#discussion_r99467496
X-GitHub-Login: taktoa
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

Ah, I didn't know that. Pushed the YYYY-MM-DD version.
