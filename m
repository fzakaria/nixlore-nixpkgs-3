From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Sun, 03 May 2020 04:33:59 +0000
Message-ID: <86281.rc419045766@nixpkgs.nixlore.dev>
In-Reply-To: <86281.rc418143330@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev> <86281.rc418143330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#discussion_r419045766
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -42,6 +42,7 @@ in buildPythonApplication rec {
>  
>    nativeBuildInputs = [ wrapGAppsHook ];
>    buildInputs = [
> +    gtk3 glib

Aha, that was in the documentation you gave me, wasn't it. With that all the variables for gtk3 and glib show up as well as one for gobject-introspection. Thanks.
