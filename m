From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vbam: add wxWidgets GUI
Date: Fri, 12 Nov 2021 16:49:41 +0000
Message-ID: <76617.rc748438380@nixpkgs.nixlore.dev>
In-Reply-To: <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
References: <76617@nixpkgs.nixlore.dev> <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76617#discussion_r748438380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
> @@ -11,18 +12,23 @@
> [...]
> +, gtk2
> +, wxGTK
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "visualboyadvance-m";
> -  version = "2.1.4";
> +  version = "2019-12-26";

```suggestion
  version = "unstable-2019-12-26";
```
