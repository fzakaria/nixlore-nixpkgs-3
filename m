From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: python2 -> python3
Date: Thu, 19 Dec 2019 06:25:07 +0000
Message-ID: <75910.rc359702974@nixpkgs.nixlore.dev>
In-Reply-To: <75910.rc359653869@nixpkgs.nixlore.dev>
References: <75910@nixpkgs.nixlore.dev> <75910.rc359653869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75910#discussion_r359702974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -68,7 +68,7 @@ python2Packages.buildPythonApplication {
>      pkgconfig
>    ];
>  
> -  pythonPath = with python2Packages; [
> +  pythonPath = with python3Packages; [
>      dbus
>      pillow
>      pygobject2

happens to me all the time as well :(
