From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 15:03:53 +0000
Message-ID: <22888.rc101774072@nixpkgs.nixlore.dev>
In-Reply-To: <22888.rc101769776@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev> <22888.rc101769776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#discussion_r101774072
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
> @@ -4,11 +4,17 @@
>  , compton, procps, iproute, coreutils, curl, alsaUtils, findutils, xterm
>  , which, dbus, nettools, git, asciidoc, doxygen
>  , xmlto, docbook_xml_dtd_45, docbook_xsl, findXMLCatalogs
> -, libxkbcommon, xcbutilxrm
> +, libxkbcommon, xcbutilxrm, lib, pkgs,

@Mic92 I believe I changed it to what I believe you mean ?
