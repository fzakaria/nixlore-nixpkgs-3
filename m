From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Mon, 03 Jun 2019 10:42:53 +0000
Message-ID: <61190.rc289785566@nixpkgs.nixlore.dev>
In-Reply-To: <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r289785566
X-GitHub-Login: ngerstle-cognite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rancher/k3d;
> +    description = "A helper to run k3s (Lightweight Kubernetes. 5 less than k8s) in a docker container";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ngerstle ];

I'm happy to give over being maintainer to more active/invested individuals
