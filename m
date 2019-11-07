From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gripgen: init at 0.8
Date: Thu, 07 Nov 2019 10:04:24 +0000
Message-ID: <72893.rc343566773@nixpkgs.nixlore.dev>
In-Reply-To: <72893.patch.125615b37886@nixpkgs.nixlore.dev>
References: <72893@nixpkgs.nixlore.dev> <72893.patch.125615b37886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72893#discussion_r343566773
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gripgen/default.nix b/pkgs/tools/text/gripgen/default.nix
> @@ -0,0 +1,25 @@
> +{ boost, catch2, cmake, fetchFromGitHub, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gripgen";

```suggestion
  pname = "grip";
```

gripgen is only the tool to generate the database. (Also change commit and all-packages.nix)
