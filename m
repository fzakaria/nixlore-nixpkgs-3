From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Tue, 09 Jan 2018 07:19:31 +0000
Message-ID: <33633.rc160332797@nixpkgs.nixlore.dev>
In-Reply-To: <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160332797
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    desktopName = "dbeaver";
> +    comment = "SQL Integrated Development Environment";
> +    genericName = "SQL Integrated Development Environment";
> +    categories = "Application;Development;";
> +  };
> +
> +  buildInputs = [
> +    makeWrapper fontconfig freetype glib gtk2

Shouldn't `makeWrapper` be a `nativeBuildInput` ?
