From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: 3.29 -> 3.30
Date: Thu, 22 Aug 2019 17:54:45 +0000
Message-ID: <67240.rc316810064@nixpkgs.nixlore.dev>
In-Reply-To: <67240.patch.39f645ac5b18@nixpkgs.nixlore.dev>
References: <67240@nixpkgs.nixlore.dev> <67240.patch.39f645ac5b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67240#discussion_r316810064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23433,7 +23433,7 @@ in
>  
>    netlogo = callPackage ../applications/science/misc/netlogo { };
>  
> -  ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
> +  ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };

or change directory name
```suggestion
  ns-3 = callPackage ../development/libraries/science/networking/ns3 { python = python3; };
```
