From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Sun, 06 Dec 2026 21:44:38 +0000
Message-ID: <598263.rc4819012181@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4819012181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214438.3DX2LHy_eGYgNe8Yq0oziHP0a46ZOcoXMNMsVqKkwCI@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,277 @@
> [...]
> +  libt2piv = stdenv.mkDerivation (finalAttrs: {
> +    pname = "libt2piv";
> +    version = "2.7.3";
> +
> +    src = fetchFromGitHub {
> +      owner = "token2";
> +      repo = "fido2-manage";
> +      tag = "0.2.2";

Why does this not match version?
