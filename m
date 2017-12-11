From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document the firewall port ranges options
Date: Mon, 11 Dec 2017 09:22:02 +0000
Message-ID: <32540.rc156017566@nixpkgs.nixlore.dev>
In-Reply-To: <32540.rc155981529@nixpkgs.nixlore.dev>
References: <32540@nixpkgs.nixlore.dev> <32540.rc155981529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32540#discussion_r156017566
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/firewall.xml b/nixos/doc/manual/configuration/firewall.xml
> @@ -25,8 +25,21 @@ networking.firewall.allowedTCPPorts = [ 80 443 ];
> [...]
> +  { from = 8000; to = 8010; }
> +];
> +</programlisting>
> +
> +Similarly, UDP port ranges can be opened through
> +<option>networking.firewall.allowedUDPPortRanges</option>.
> +
> +Also of interest is

Better?
