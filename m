From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 15:44:33 +0000
Message-ID: <65017.rc304989190@nixpkgs.nixlore.dev>
In-Reply-To: <65017.patch.e66408a25b51@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev> <65017.patch.e66408a25b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#discussion_r304989190
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -5,7 +5,7 @@
>  , libelf, libvdpau, python3Packages
>  , libglvnd
>  , enableRadv ? true
> -, galliumDrivers ? ["auto"]
> +, galliumDrivers ? ["auto" "iris" ]

"iris" should just be built on linux
