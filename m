From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Tue, 08 Sep 2020 07:53:39 +0000
Message-ID: <86225.rc484721752@nixpkgs.nixlore.dev>
In-Reply-To: <86225.rc483100427@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev> <86225.rc483100427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r484721752
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ${cfg.tcpReadTimeOut}
> +    ${cfg.tcpConnectTimeOut}
> +    ${cfg.localnet}
> +    ${cfg.proxies}
> +    ${cfg.extraConfig}
> +  '';
> +
> +  proxyOptions = {

Done via f9bdbf2a13d9db1f51f7b361cb3de7cb68bea9ab
