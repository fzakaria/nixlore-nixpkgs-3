From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:52:31 +0000
Message-ID: <45670.rc214551204@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.8d62d7972f9c@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.8d62d7972f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214551204
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/kubernetes.xml b/nixos/doc/manual/configuration/kubernetes.xml
> @@ -0,0 +1,127 @@
> [...]
> +services.kubernetes = {
> +  apiserver.enable = true;
> +  controllerManager.enable = true;
> +  scheduler.enable = true;
> +  addonManager.enable = true;
> +  proxy.enable = true;
> +  flannel.enable = true;
> +};

... and configure them appropriately by hand
