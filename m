From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: add missing gdk-pixbuf to buildInputs
Date: Mon, 09 Dec 2019 03:15:46 +0000
Message-ID: <75321.rc355248328@nixpkgs.nixlore.dev>
In-Reply-To: <75321.patch.e884b38ad4cc@nixpkgs.nixlore.dev>
References: <75321@nixpkgs.nixlore.dev> <75321.patch.e884b38ad4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75321#discussion_r355248328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
> @@ -36,6 +36,7 @@ python3.pkgs.buildPythonApplication rec {
>    buildInputs = [
>      glib
>      libnotify
> +    gdk-pixbuf

you need to add this to the function arguments.
