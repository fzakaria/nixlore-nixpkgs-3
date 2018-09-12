From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.35 -> 0.9.36
Date: Wed, 12 Sep 2018 19:36:38 +0000
Message-ID: <46560.rc217161874@nixpkgs.nixlore.dev>
In-Reply-To: <46560.rc216917514@nixpkgs.nixlore.dev>
References: <46560@nixpkgs.nixlore.dev> <46560.rc216917514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46560#discussion_r217161874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/eolie/default.nix b/pkgs/applications/networking/browsers/eolie/default.nix
> @@ -1,45 +1,53 @@
> [...]
> +  ];
>  
> -  pythonPath = with python36Packages; [
> +  pythonPath = with python3.pkgs; [
>      beautifulsoup4
>      pycairo
>      pygobject3
>      python-dateutil

That is for the firefox sync service. I haven't packaged those deps so the feature is disabled.
Nothing to worry about. :+1:
