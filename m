From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:55:45 +0000
Message-ID: <605990.rc5023099597@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.3f664a8b01f1@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.3f664a8b01f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023099597
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195545.klpkNvjtUBL1K5xDNySJ6AJABuUaI2UWJdp0l_JJ2ww@z>

> diff --git a/pkgs/development/ocaml-modules/farfadet/default.nix b/pkgs/development/ocaml-modules/farfadet/default.nix
> @@ -40,4 +42,4 @@ stdenv.mkDerivation rec {
>      inherit (ocaml.meta) platforms;
>      broken = lib.versionOlder ocaml.version "4.3";

```suggestion
```
