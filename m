From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 18 Nov 2018 13:19:58 +0000
Message-ID: <38545.rc234444450@nixpkgs.nixlore.dev>
In-Reply-To: <38545.rc234443301@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev> <38545.rc234443301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#discussion_r234444450
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, aspell, boost, expat, expect, intltool, libxml2, libxslt, pcre, wxGTK, xercesc }:
> +
> +stdenv.mkDerivation rec {
> +  name = "xmlcopyeditor-${version}";
> +  version = "1.2.1.3";

It's a WIP macOS (only?) port as I understand it.

http://xml-copy-editor.sourceforge.net/ and https://sourceforge.net/projects/xml-copy-editor/files/xmlcopyeditor-linux/ still points to v1.2.1.3 for Linux (or Windows).
