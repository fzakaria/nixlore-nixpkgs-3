From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn5_cudatoolkit80: adding to main repo
Date: Fri, 04 Nov 2016 09:53:58 +0000
Message-ID: <20132.rc86514386@nixpkgs.nixlore.dev>
In-Reply-To: <20132.rc86502808@nixpkgs.nixlore.dev>
References: <20132@nixpkgs.nixlore.dev> <20132.rc86502808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20132#discussion_r86514386
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/8.0-5.0/default.nix b/pkgs/development/libraries/science/math/cudnn/8.0-5.0/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      Register yourself to NVIDIA Accelerated Computing Developer Program, retrieve the cuDNN library
> +      at https://developer.nvidia.com/cudnn, and run the following command in the download directory:
> +      nix-prefetch-url file://${name}
> +    '';
> +    sha256 = "af80eb1ce0cb51e6a734b2bdc599e6d50b676eab3921e5bddfe5443485df86b6";
> +  };
> +
> +  phases = "unpackPhase installPhase fixupPhase";

I see. Recently more people started including this but it shouldn't be done.
