From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Tue, 18 Feb 2020 17:35:12 +0000
Message-ID: <80444.rc380827042@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc380785040@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc380785040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r380827042
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -937,6 +937,8 @@ in {
>  
>    osmnx = callPackage ../development/python-modules/osmnx { };
>  
> +  OSMPythonTools = callPackage ../development/python-modules/OSMPythonTools { };

personally I like the normalized lowercase names, as I don't have to worry about capitalization when writing expressions.
