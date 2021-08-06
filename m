From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:27:43 +0000
Message-ID: <66415.rc684011231@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684011231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/default.nix b/pkgs/games/crossfire/default.nix
> @@ -0,0 +1,38 @@
> +pkgs:
> +
> +let
> +  callPackage = pkgs.callPackage;
> +in rec {
> +  crossfire-client = callPackage ./crossfire-client.nix {
> +    version = "1.73.0"; rev = 20680;

```suggestion
    version = "1.73.0";
    rev = 20680;
```
