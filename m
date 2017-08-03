From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Thu, 03 Aug 2017 10:19:55 +0000
Message-ID: <27856.rc131105084@nixpkgs.nixlore.dev>
In-Reply-To: <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev> <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#discussion_r131105084
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/6/default.nix b/pkgs/development/compilers/gcc-arm-embedded/6/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors (Cortex-M0/M0+/M3/M4/M7, Cortex-R4/R5/R7/R8)";
> +    homepage = https://developer.arm.com/open-source/gnu-toolchain/gnu-rm;
> +    license = with stdenv.lib.licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
> +    maintainers = [ "vinymeuh" ];

Perhaps add yourself to lib/maintainers.nix (preferably in a separate commit) and then refer to that entry here?
