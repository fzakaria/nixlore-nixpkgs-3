From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Thu, 13 Feb 2020 17:13:12 +0000
Message-ID: <79846.rc379000863@nixpkgs.nixlore.dev>
In-Reply-To: <79846.patch.6d9abce2a8e6@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.patch.6d9abce2a8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r379000863
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/use-go-module.patch b/pkgs/applications/networking/cluster/argocd/use-go-module.patch
> @@ -0,0 +1,3058 @@
> +diff --git a/Gopkg.lock b/Gopkg.lock

Is generating this patch reproducible? Should we include an `update.sh` in this directory to get it to generate a patch on the fly?
