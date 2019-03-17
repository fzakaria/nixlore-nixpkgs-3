From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: csound-manual by using newer git revision
Date: Sun, 17 Mar 2019 20:30:05 +0000
Message-ID: <57663.rc266257530@nixpkgs.nixlore.dev>
In-Reply-To: <57663.rc265828616@nixpkgs.nixlore.dev>
References: <57663@nixpkgs.nixlore.dev> <57663.rc265828616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57663#discussion_r266257530
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-manual/default.nix b/pkgs/applications/audio/csound/csound-manual/default.nix
> @@ -1,18 +1,19 @@
> [...]
> +  stdenv, fetchFromGitHub, docbook_xsl,
> +  docbook_xml_dtd_45, python, pygments,
> +  libxslt
>  }:
>  
>  stdenv.mkDerivation rec {
>    version = "6.12.0";
>    name = "csound-manual-${version}";

You're safe to review again :)
