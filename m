From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: csound-manual by using newer git revision
Date: Fri, 15 Mar 2019 02:07:52 +0000
Message-ID: <57663.rc265828616@nixpkgs.nixlore.dev>
In-Reply-To: <57663.patch.27f845a20a87@nixpkgs.nixlore.dev>
References: <57663@nixpkgs.nixlore.dev> <57663.patch.27f845a20a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57663#discussion_r265828616
X-GitHub-Login: ryantm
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

```suggestion
  pname = "csound-manual";
```
