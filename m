From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: 2016-05-05 -> 2016-10-13
Date: Sat, 15 Oct 2016 08:25:39 +0000
Message-ID: <19572.rc83528288@nixpkgs.nixlore.dev>
In-Reply-To: <19572.patch.95c7ad594796@nixpkgs.nixlore.dev>
References: <19572@nixpkgs.nixlore.dev> <19572.patch.95c7ad594796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19572#discussion_r83528288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -3,13 +3,13 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  rev = "b7196aaff72b90bb6ea0464a9f7b37d140db3230";
> -  name = "i3lock-fancy-2016-05-05_rev${builtins.substring 0 7 rev}";
> +  rev = "546ce2e71bd2339f2134904c7d22062e86105b46";
> +  name = "i3lock-fancy-2016-10-13_rev${builtins.substring 0 7 rev}";

do we want to adapt to the new naming scheme, which includes the `-unstable-` infix here as well?
