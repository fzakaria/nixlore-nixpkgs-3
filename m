From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:59:16 +0000
Message-ID: <605990.rc5023139224@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.04f246971392@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.04f246971392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023139224
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195916.tgs6oN03YiGvAk4TIkD7WEfcwPXUXN2ot8UlGrpefTo@z>

> diff --git a/pkgs/development/tools/ocaml/camlidl/default.nix b/pkgs/development/tools/ocaml/camlidl/default.nix
> @@ -57,4 +61,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ lib.maintainers.roconnor ];
>      broken = !(lib.versionAtLeast ocaml.version "4.03");

```suggestion
```
