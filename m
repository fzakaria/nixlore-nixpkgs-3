From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: Add me, @Ericson2314, to a few things please
Date: Tue, 19 Dec 2017 00:04:57 +0000
Message-ID: <32827.rc157634412@nixpkgs.nixlore.dev>
In-Reply-To: <32827.patch.cada00bc4982@nixpkgs.nixlore.dev>
References: <32827@nixpkgs.nixlore.dev> <32827.patch.cada00bc4982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32827#discussion_r157634412
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -10,18 +10,19 @@
> [...]
> -/pkgs/top-level/stage.nix   @nbp
> +/default.nix                          @nbp
> +/pkgs/top-level/default.nix           @nbp @Ericson2314
> +/pkgs/top-level/impure.nix            @nbp @Ericson2314
> +/pkgs/top-level/stage.nix             @nbp @Ericson2314
> +/pkgs/stdenv                          @edolstra
> +/pkgs/build-support/cc-wrapper        @edolstra @Ericson2314
> +/pkgs/build-support/bintools-wrapper  @edolstra @Ericson2314

The PR of mine making this was just merged, and `binutils-wrapper` just as important as `cc-wrapper` (from which it was factored out of) and so everyone owning `cc-wrapper` should own it too.
