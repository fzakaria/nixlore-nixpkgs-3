From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Wed, 25 Jul 2018 12:27:57 +0000
Message-ID: <44074.rc205088811@nixpkgs.nixlore.dev>
In-Reply-To: <44074.patch.c28ab4b4f364@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev> <44074.patch.c28ab4b4f364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#discussion_r205088811
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcomicbook/default.nix b/pkgs/applications/graphics/qcomicbook/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/stolowski/QComicBook;
> +    description = "Comic book reader in Qt5";
> +    license = licenses.gpl2;
> +
> +    longDescription = ''QComicBook is a viewer for PDF files and comic book archives containing

Nit: The preferred formatting is:
```
longDescription = ''
  QComicBook  is a viewer...
'';
