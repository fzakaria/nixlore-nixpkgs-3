From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: rewrite and restructure
Date: Tue, 13 Mar 2018 14:12:30 +0000
Message-ID: <36909.rc174144686@nixpkgs.nixlore.dev>
In-Reply-To: <36909@nixpkgs.nixlore.dev>
References: <36909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36909#discussion_r174144686
X-GitHub-Login: grahamc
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

What is wrong with these FIXMEs?
