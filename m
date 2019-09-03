From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Sep 2019 18:55:22 +0000
Message-ID: <68014.rc320426801@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc320368274@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc320368274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r320426801
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  checkPhase = "ctest";
> +
> +  meta = with stdenv.lib; {
> +    description = "Deep Neural Network Library (DNNL)";
> +    homepage = "https://intel.github.io/mkl-dnn/dev_guide_transition_to_dnnl.html";
> +    licence = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = [];

yea, not sure what would be preferable
