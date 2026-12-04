From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slixmpp: 1.17.0 -> 1.18.0
Date: Fri, 04 Dec 2026 17:46:52 +0000
Message-ID: <594621.rc4803561502@nixpkgs.nixlore.dev>
In-Reply-To: <594621.patch.c3bf9c2fad16@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev> <594621.patch.c3bf9c2fad16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621#discussion_r4803561502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204174652.tdUlsxPCAVcQ5AEO5m-xNYHnVSHckm8lkc4FoZmNAJU@z>

> diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
> @@ -29,6 +29,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      dependency-groups
>      setuptools
>      slixmpp

do we need aiodns or pycares, too? https://codeberg.org/poezio/poezio/src/tag/v0.18/requirements.txt#L3
