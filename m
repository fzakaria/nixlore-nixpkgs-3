From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dafny: pin z3 and Boogie version
Date: Sun, 18 Oct 2020 20:24:42 +0000
Message-ID: <81608.rc507209079@nixpkgs.nixlore.dev>
In-Reply-To: <81608.patch.7b7efa47e769@nixpkgs.nixlore.dev>
References: <81608@nixpkgs.nixlore.dev> <81608.patch.7b7efa47e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81608#discussion_r507209079
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -326,14 +326,14 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>  
>    Boogie = buildDotnetPackage rec {
>      baseName = "Boogie";
> -    version = "2019-06-20";
> -    name = "${baseName}-unstable-${version}";
> +    version = "2.4.1";
> +    name = "${baseName}-${version}";

`pname`, maybe?
