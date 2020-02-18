From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Tue, 18 Feb 2020 18:09:30 +0000
Message-ID: <80444.rc380845291@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc380785040@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc380785040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r380845291
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -937,6 +937,8 @@ in {
>  
>    osmnx = callPackage ../development/python-modules/osmnx { };
>  
> +  OSMPythonTools = callPackage ../development/python-modules/OSMPythonTools { };

Renamed attribute and derivation `pname` to lowercase with https://github.com/NixOS/nixpkgs/compare/204efd6757524f031e7e54be50907cf0d447b8c2..b73b61cbc881f9edf9f12ad0f2bec09b3da66c16

Kept `fetchPypi` `pname` mixed case.
