From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Sun, 12 May 2019 16:56:47 +0000
Message-ID: <61190.rc283145164@nixpkgs.nixlore.dev>
In-Reply-To: <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r283145164
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "180q7a95znpkhfqcaw3asqrq22r6ppw98qsggp2wfm746mllg5pc";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast and modern static website engine.";

I think you did a mistake with the description
