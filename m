From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Thu, 11 Jun 2020 12:32:00 +0000
Message-ID: <85776.rc438747585@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r438747585
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv
> +, fetchFromGitHub
> +, pkgconfig
> +}:
> +stdenv.mkDerivation rec {

nitpicking, but...
```suggestion
}:

stdenv.mkDerivation rec {
```
