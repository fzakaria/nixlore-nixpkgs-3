From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document the firewall port ranges options
Date: Mon, 11 Dec 2017 04:20:05 +0000
Message-ID: <32540.rc155981529@nixpkgs.nixlore.dev>
In-Reply-To: <32540.patch.63af1f78075a@nixpkgs.nixlore.dev>
References: <32540@nixpkgs.nixlore.dev> <32540.patch.63af1f78075a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32540#discussion_r155981529
X-GitHub-Login: fpletz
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

Note that this isn't markdown but docbook, so en emtpy line will not produce a new paragraph. You need to close the para tag and open a new one.
