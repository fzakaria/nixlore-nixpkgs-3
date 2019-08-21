From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Wed, 21 Aug 2019 12:43:08 +0000
Message-ID: <66723.rc316162414@nixpkgs.nixlore.dev>
In-Reply-To: <66723.rc315756552@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.rc315756552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r316162414
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -321,10 +322,11 @@ stdenv.mkDerivation rec {
>      '';
>  
>      genericPatches = ''
> -      # Substitute python's stub shebang to plain python path. (see TODO add pr URL)
> +      # Substitute j2objc and objc wrapper's python shebang to plain python path.

I've added a comment explaining this.
