From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 13:51:28 +0000
Message-ID: <69175.rc326902294@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326896441@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326896441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326902294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +
> +    strictConnect = {
> +      type = types.bool;
> +      default = false;
> +      description = "Add router with pubkey to list of routers we connect directly to.";
> +    };
> +
> +    exitNode = {

Ah, this is embarrassing, I can't believe that flew over my head with how many times I looked over it.
Thank you, ahaha.
