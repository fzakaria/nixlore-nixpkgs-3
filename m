From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 10:19:10 +0000
Message-ID: <20408.rc87771496@nixpkgs.nixlore.dev>
In-Reply-To: <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev> <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#discussion_r87771496
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ autoconf automake libtool ];
> +
> +  preConfigure = ''
> +    patchShebangs .
> +    ./autogen.sh
> +  '';
> +
> +  meta = {

Would you like to maintain the package?
