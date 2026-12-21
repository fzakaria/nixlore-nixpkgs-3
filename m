From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.dolmen: 0.10 -> 0.11, alt-ergo: 2.6.5 -> 2.7.0pre3, colibri2: 0.6 -> 0.7.1, why3find: 1.3.1 -> 1.4.0
Date: Mon, 21 Dec 2026 16:41:36 +0000
Message-ID: <603639.rc5004651380@nixpkgs.nixlore.dev>
In-Reply-To: <603639.patch.0617facb63b8@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev> <603639.patch.0617facb63b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639#discussion_r5004651380
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/flint/default.nix b/pkgs/development/ocaml-modules/flint/default.nix
> @@ -27,8 +33,15 @@ buildDunePackage (finalAttrs: {
>      zarith
>      ctypes

`ctypes` is no longer used.
