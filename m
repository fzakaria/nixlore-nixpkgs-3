From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:56:42 +0000
Message-ID: <605990.rc5023111034@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.fe5d332d2b53@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.fe5d332d2b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023111034
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195642.0YvtB1VWnYRX-72RwSMRk6sHueJWvQq-iF6HWkNGTC0@z>

> diff --git a/pkgs/development/ocaml-modules/javalib/default.nix b/pkgs/development/ocaml-modules/javalib/default.nix
> @@ -53,4 +55,4 @@ stdenv.mkDerivation rec {
>      inherit (ocaml.meta) platforms;
>      broken = !(lib.versionAtLeast ocaml.version "4.08");

```suggestion
```
