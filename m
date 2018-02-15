From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] stubby: init at 0.2.1
Date: Thu, 15 Feb 2018 07:54:47 +0000
Message-ID: <34975.rc168399501@nixpkgs.nixlore.dev>
In-Reply-To: <34975@nixpkgs.nixlore.dev>
References: <34975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34975#discussion_r168399501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stubby/default.nix b/pkgs/tools/networking/stubby/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "A local DNS Privacy stub resolver (using DNS-over-TLS)";
> +    longDescription = ''
> +Stubby is an application that acts as a local DNS Privacy stub
> +resolver (using RFC 7858, aka DNS-over-TLS). Stubby encrypts DNS
> +queries sent from a client machine (desktop or laptop) to a DNS
> +Privacy resolver increasing end user privacy. Stubby is developed by
> +the getdns team.
> +'';

Indentation, please, just as it was for getdns in the end https://github.com/NixOS/nixpkgs/pull/34921/files#diff-3f19f5b14f3dc0b7cdf83623bc28eb3cR25
