From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] albert: 0.14.22 -> 0.15.0
Date: Wed, 19 Dec 2018 22:01:15 +0000
Message-ID: <52532.rc243090909@nixpkgs.nixlore.dev>
In-Reply-To: <52532.patch.c6fd11261072@nixpkgs.nixlore.dev>
References: <52532@nixpkgs.nixlore.dev> <52532.patch.c6fd11261072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52532#discussion_r243090909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
> @@ -1,24 +1,22 @@
>  { mkDerivation, lib, fetchFromGitHub, makeWrapper, qtbase,
> -  qtdeclarative, qtsvg, qtx11extras, muparser, cmake, python3 }:
> +  qtdeclarative, qtsvg, qtx11extras, muparser, cmake, python3,
> +  qt5 }:

```suggestion
  qtcharts }:
```

should work
