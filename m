From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Fri, 01 Mar 2019 18:51:23 +0000
Message-ID: <56428.rc261717328@nixpkgs.nixlore.dev>
In-Reply-To: <56428.patch.527d23657826@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.patch.527d23657826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261717328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9014,7 +9014,7 @@ in
>  
>    phantomjs = callPackage ../development/tools/phantomjs { };
>  
> -  phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
> +  phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };

Please remove the trailing whitespace here when you cleanup the history.
