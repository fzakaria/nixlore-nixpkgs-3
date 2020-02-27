From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 2.0.0 -> 2.7.1 (stable) + 2.0.0 -> 2.8.0-dev.10.0 (dev)
Date: Thu, 27 Feb 2020 13:18:03 +0000
Message-ID: <78475.rc385119162@nixpkgs.nixlore.dev>
In-Reply-To: <78475.patch.1204e44cad3e@nixpkgs.nixlore.dev>
References: <78475@nixpkgs.nixlore.dev> <78475.patch.1204e44cad3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78475#discussion_r385119162
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25783,9 +25783,9 @@ in
> [...]
>  
>    dart = callPackage ../development/interpreters/dart { };
> -  dart_stable = dart.override { version = "2.0.0"; };
> -  dart_old = dart.override { version = "1.24.3"; };
> -  dart_dev = dart.override { version = "2.0.0-dev.26.0"; };
> +  dart_old = dart.override    { version = "1.24.3";         };
> +  dart_stable = dart.override { version = "2.7.1";          };
> +  dart_dev = dart.override    { version = "2.8.0-dev.10.0"; };

I know this looks nice, but it's better if editors just vertically aligned in the buffer.
Could you revert it? It's not a codestyle we have.
