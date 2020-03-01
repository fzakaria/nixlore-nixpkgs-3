From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 21:06:44 +0000
Message-ID: <80812.rc386140865@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386140865
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2464,6 +2464,36 @@ in
> [...]
> +    enableOpenconnect = false;
> +    enableOpenvpn = false;
> +    enableVpnc = false;
> +    vpnc = false;
> +    enablePolkit = false;
> +    enablePptp = false;
> +    enableLoopback = false;
> +    # enableEthernet = false;

Add a comment why there are some uncommented settings.
