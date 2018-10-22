From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Mon, 22 Oct 2018 20:45:41 +0000
Message-ID: <48829.rc227131830@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227131830
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -1,20 +1,30 @@
> [...]
> +, x11Support ? true, xorg ? null, xcb ? null
>  }:
>  
>  let pname = "wlroots";
> -    version = "unstable-2018-03-16";
> -in stdenv.mkDerivation rec {
> +    version = "0.1";
> +in stdenv.mkDerivation {

```suggestion
in stdenv.mkDerivation rec {
```
