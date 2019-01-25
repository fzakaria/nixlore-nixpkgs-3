From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 15:47:41 +0000
Message-ID: <44086.rc251031848@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.76218fdc3a02@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.76218fdc3a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251031848
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -410,6 +414,8 @@ in {
>  
>    imutils = callPackage ../development/python-modules/imutils { };
>  
> +  inotify_simple = callPackage ../development/python-modules/inotify_simple { };

```suggestion
  inotify-simple = callPackage ../development/python-modules/inotify-simple { };
```

Please be sure to change the directory name also.
