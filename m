From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Wed, 21 Aug 2019 23:54:29 +0000
Message-ID: <67222.rc316448423@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.80354ee31404@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.80354ee31404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316448423
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnome-hexgl/default.nix b/pkgs/games/gnome-hexgl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-hexgl";
> +  version = "unstable-2019-08-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexlarsson";
> +    repo = "gnome-hexgl";

```suggestion
    repo = pname;
```
