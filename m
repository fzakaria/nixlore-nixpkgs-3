From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:43:15 +0000
Message-ID: <75435.rc426280995@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426279813@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426279813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426280995
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,66 @@
> [...]
>    nativeBuildInputs = [
> -    intltool
>      pkgconfig
> -    autoreconfHook # Drop with above patch
> -    gtk-doc # Drop with above patch
> +    meson
> +    ninja
> +    intltool

That was it, thank you.
