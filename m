From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilingnome: init at 2019-01-18
Date: Thu, 04 Apr 2019 20:33:32 +0000
Message-ID: <58980.rc272356541@nixpkgs.nixlore.dev>
In-Reply-To: <58980.patch.0ceb51bebd00@nixpkgs.nixlore.dev>
References: <58980@nixpkgs.nixlore.dev> <58980.patch.0ceb51bebd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58980#discussion_r272356541
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix b/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-tilingnome";
> +  version = "unstable-2019-01-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "rliang";
> +    repo = "gnome-shell-extension-tilingnome";

```suggestion
    repo = pname;
```
