From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:58:38 +0000
Message-ID: <605990.rc5023132359@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.d1a9bc55f7a5@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.d1a9bc55f7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023132359
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195838.iYlVOMahDNt6mllaJ46Cq_BVuRe30SfIkHivS21jC6w@z>

> diff --git a/pkgs/development/ocaml-modules/rresult/default.nix b/pkgs/development/ocaml-modules/rresult/default.nix
> @@ -39,4 +41,4 @@ stdenv.mkDerivation rec {
>      inherit (ocaml.meta) platforms;
>      broken = !(lib.versionAtLeast ocaml.version "4.07");

```suggestion
```
