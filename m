From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Thu, 12 Oct 2017 15:32:43 +0000
Message-ID: <30330.rc144326286@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144326286
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1115,6 +1115,8 @@ with pkgs;
>  
>    hid-listen = callPackage ../tools/misc/hid-listen { };
>  
> +  home-manager = callPackage ../applications/misc/home-manager {};

I think Home Manager would be [considered](https://nixos.org/nixpkgs/manual/#sec-hierarchy) a tool rather than an application since it is not intended for interactive use.
