From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:57:54 +0000
Message-ID: <605990.rc5023124495@nixpkgs.nixlore.dev>
In-Reply-To: <605990.r6467464458@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.r6467464458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023124495
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195754.DK_XrkKPVOgKqP6D1Iv05OS6pnOf2_uJkI4czJCdO4U@z>

> diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
> @@ -52,4 +54,4 @@ stdenv.mkDerivation rec {
>      inherit (ocaml.meta) platforms;
>      broken = !(lib.versionAtLeast ocaml.version "4.02");

```suggestion
```
