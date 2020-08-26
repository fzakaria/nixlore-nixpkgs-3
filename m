From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bront_fonts: init at 2015-06-28
Date: Wed, 26 Aug 2020 15:55:33 +0000
Message-ID: <86450.rc477409887@nixpkgs.nixlore.dev>
In-Reply-To: <86450.patch.29ea4c3f5e73@nixpkgs.nixlore.dev>
References: <86450@nixpkgs.nixlore.dev> <86450.patch.29ea4c3f5e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86450#discussion_r477409887
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/bront/default.nix b/pkgs/data/fonts/bront/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenvNoCC, lib, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation { 
> +  name = "bront_fonts";

```suggestion
  pname = "bront_fonts";
```
