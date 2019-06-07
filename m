From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 23:57:23 +0000
Message-ID: <62744.rc291784072@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291762471@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291762471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291784072
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -5,8 +5,12 @@ let
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
>    };
> +  nodeSourcePackages = import ./composition-source-v10.nix {

Package moved to its own directory.
