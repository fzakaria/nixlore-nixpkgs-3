From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.junit-xml: init at 1.8
Date: Mon, 06 Jan 2020 12:33:05 +0000
Message-ID: <67730.rc363275080@nixpkgs.nixlore.dev>
In-Reply-To: <67730.patch.dcd284850efa@nixpkgs.nixlore.dev>
References: <67730@nixpkgs.nixlore.dev> <67730.patch.dcd284850efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67730#discussion_r363275080
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6701,6 +6701,7 @@ in {
>  
>    pony = callPackage ../development/python-modules/pony { };
>  
> +  junit-xml = callPackage ../development/python-modules/junit-xml { };

please add this at an appropriate sorted location
