From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Thu, 25 Apr 2019 08:35:19 +0000
Message-ID: <60176.rc278447216@nixpkgs.nixlore.dev>
In-Reply-To: <60176.patch.9da62cb0b362@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.patch.9da62cb0b362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278447216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -38,6 +40,10 @@ in python3.pkgs.buildPythonApplication rec {
>    };
>  
>    patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;

According to the eval status `fix-paths.patch` isn't in tree (file doesn't exist).
