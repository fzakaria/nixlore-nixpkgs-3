From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:55:58 +0000
Message-ID: <605990.rc5023102048@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.a3908d7e4781@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.a3908d7e4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023102048
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195558.Mhu_12pOoUYHPiEOwIkMWwWeA9JuLcOc9OV2lbXvhKo@z>

> diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
> @@ -41,4 +43,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ lib.maintainers.vbgl ];
>      broken = lib.versionOlder ocaml.version "4.08";

```suggestion
```
