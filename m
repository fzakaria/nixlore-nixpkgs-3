From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 16:59:47 +0000
Message-ID: <591796.rc4721952590@nixpkgs.nixlore.dev>
In-Reply-To: <591796.rc4720518754@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.rc4720518754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4721952590
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127165947.fSOWAoKVXNW-8eIS7t4LomAoLD-0hsPnqVBAI7C9AfQ@z>

> diff --git a/pkgs/by-name/na/nanoda/package.nix b/pkgs/by-name/na/nanoda/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "nanoda";

Oops. Looks like that got merged in between me starting to work on this and now.
