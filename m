From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Mon, 13 May 2019 10:16:59 +0000
Message-ID: <61190.rc283277503@nixpkgs.nixlore.dev>
In-Reply-To: <61190.rc283145164@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.rc283145164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r283277503
X-GitHub-Login: ngerstle-cognite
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

:laughing: whoops!
I did end up copying the hugo default.nix- will correct asap :)
