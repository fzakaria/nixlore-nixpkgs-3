From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 06:57:04 +0000
Message-ID: <33886.rc161968964@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.434ddab5cfc8@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.434ddab5cfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161968964
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnet/1.1.nix b/pkgs/development/libraries/libnet/1.1.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installFlags = [
> +    "sysconfdir=\${out}/etc"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sam-github/libnet;
> +    description = "Portable framework for low-level network packet construction";
> +    license = [ licenses.bsd2 licenses.bsd3 ];

Same here. Can be simplified.
