From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:58:39 +0000
Message-ID: <27879.rc130966058@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130966058
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
> @@ -18,7 +24,6 @@ source @out@/nix-support/utils.sh
>  # Figure out if linker flags should be passed.  GCC prints annoying
>  # warnings when they are not needed.
>  dontLink=0

This is a dead variable, but used in commented code, so I guess I'll leave it for now.
