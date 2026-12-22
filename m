From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:57:00 +0000
Message-ID: <605990.rc5023114428@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.13817cf6a7a1@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.13817cf6a7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023114428
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195700.r1XUX-lI9Ewjwz01hjVUMleIGyJdy-i0AokdADvek8A@z>

> diff --git a/pkgs/development/ocaml-modules/lablgl/default.nix b/pkgs/development/ocaml-modules/lablgl/default.nix
> @@ -75,4 +77,4 @@ stdenv.mkDerivation rec {
>      mainProgram = "lablglut";
>      broken = lib.versionOlder ocaml.version "4.06";

```suggestion
```
