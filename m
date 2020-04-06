From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:30:06 +0000
Message-ID: <73906.rc403823988@nixpkgs.nixlore.dev>
In-Reply-To: <73906.rc403821218@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.rc403821218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403823988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./plugins-dir.patch
> +    ./use-new-notifications-default.patch

It was weird. When gala would crash it would revert to not using the new notifications if I didn't do this.
