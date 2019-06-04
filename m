From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Tue, 04 Jun 2019 08:16:08 +0000
Message-ID: <61190.rc290177222@nixpkgs.nixlore.dev>
In-Reply-To: <61190.rc289785566@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.rc289785566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r290177222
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

@kuznero would you like me to list you as the maintainer?
