From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:57:14 +0000
Message-ID: <605990.rc5023117049@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.08131536b057@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.08131536b057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023117049
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195714.B79kEdm-UfJCvu8g0Cliz3PFJ3wVfKJmUKRHrhF2vQ4@z>

> diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
> @@ -52,4 +56,4 @@ stdenv.mkDerivation rec {
>      platforms = ocaml.meta.platforms;
>      broken = !(lib.versionAtLeast ocaml.version "4.07");

```suggestion
```
