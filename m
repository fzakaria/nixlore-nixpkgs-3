From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: add withDebug option
Date: Sun, 03 Jan 2021 18:00:08 +0000
Message-ID: <85490.rc551036098@nixpkgs.nixlore.dev>
In-Reply-To: <85490.rc550288114@nixpkgs.nixlore.dev>
References: <85490@nixpkgs.nixlore.dev> <85490.rc550288114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85490#discussion_r551036098
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/default.nix b/pkgs/applications/window-managers/picom/default.nix
> @@ -1,51 +1,98 @@
> [...]
> -    uthash
>      asciidoc
>      docbook_xml_dtd_45
>      docbook_xsl
>      makeWrapper
> +    meson
> +    ninja
> +    pkgconfig

Done, thanks! :+1:
