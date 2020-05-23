From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Sat, 23 May 2020 11:01:36 +0000
Message-ID: <85776.rc429536230@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r429536230
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, faust2lv2
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "fverb";
> +  # no release yet:
> +  version = "unstable-2020-04-04";

There _is_ a release now: https://github.com/jpcima/fverb/releases/tag/bells but that tag is horrible for automatic updates etc so I opened an issue upstream: https://github.com/jpcima/fverb/issues/2
