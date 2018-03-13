From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: rewrite and restructure
Date: Tue, 13 Mar 2018 14:14:48 +0000
Message-ID: <36909.rc174145481@nixpkgs.nixlore.dev>
In-Reply-To: <36909.rc174144686@nixpkgs.nixlore.dev>
References: <36909@nixpkgs.nixlore.dev> <36909.rc174144686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36909#discussion_r174145481
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/exporters.nix b/nixos/tests/exporters.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "fritzbox"
> +    "json"
> +    "minio"
> +    "nginx" # FIXME
> +    "node"
> +    "snmp"
> +    # "unifi" # FIXME
> +    # "varnish" # FIXME

Oh no, I forgot to take out the test %)
I was just using it for myself.
(These exporters fail because they can't scrape anything in this VM)
