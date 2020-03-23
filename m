From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.mint-y-icons: init at unstable-2020-03-21
Date: Mon, 23 Mar 2020 19:43:30 +0000
Message-ID: <83126.rc396712202@nixpkgs.nixlore.dev>
In-Reply-To: <83126.patch.a9708e0a22a0@nixpkgs.nixlore.dev>
References: <83126@nixpkgs.nixlore.dev> <83126.patch.a9708e0a22a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83126#discussion_r396712202
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-y-icons/default.nix b/pkgs/desktops/cinnamon/mint-y-icons/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mint-y-icons";
> +  version = "unstable-20200321";

```suggestion
  version = "unstable-2020-03-21";
```
