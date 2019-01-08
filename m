From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Tue, 08 Jan 2019 20:47:37 +0000
Message-ID: <53380.rc246145726@nixpkgs.nixlore.dev>
In-Reply-To: <53380.rc246067157@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.rc246067157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r246145726
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -16,39 +16,31 @@ let newPython = python3.override {
> [...]
> -
>      });
>    };
>  };
>  
>  in newPython.pkgs.buildPythonApplication rec {
> -  version = "1.6.0";
> +  version = "1.9.1";

Is 1.11.2 a stable release? https://github.com/conan-io/conan/releases
