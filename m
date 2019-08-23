From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Fri, 23 Aug 2019 14:38:03 +0000
Message-ID: <65480.rc317162857@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc316866169@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc316866169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r317162857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20749,6 +20749,15 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
> +  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {

You are right.
