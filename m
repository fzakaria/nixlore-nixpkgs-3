From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Mon, 13 May 2019 10:43:35 +0000
Message-ID: <61190.rc283286959@nixpkgs.nixlore.dev>
In-Reply-To: <61190.rc283145273@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.rc283145273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r283286959
X-GitHub-Login: ngerstle-cognite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast and modern static website engine.";
> +    homepage = https://github.com/rancher/k3d;
> +    license = licenses.mit;
> +  };

Not at this point in time, though I try to chip in at times if I can help.
