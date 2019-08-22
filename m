From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 14:45:06 +0000
Message-ID: <65480.rc316719158@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315803847@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315803847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r316719158
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20510,6 +20510,17 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };

> I wonder how come all of these developers implemented these similar applications

I thought it was easier to start from scratch. At least qsyncthingtray contained some bad code (in my opinion) and the other projects were not very sophisticated anyways or had another focus.

> I think his application is the best

Thanks :-)
