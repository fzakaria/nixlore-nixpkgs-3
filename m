From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:58:19 +0000
Message-ID: <605990.rc5023129005@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.c757ff228876@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.c757ff228876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023129005
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195819.OW9LyRSuuLD5ue795ac7TfDpXEIOe8oeyfAy135QAoY@z>

> diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
> @@ -44,4 +47,4 @@ stdenv.mkDerivation rec {
>      platforms = ocaml.meta.platforms or [ ];
>      broken = lib.versionOlder ocaml.version "4.04";

```suggestion
```
