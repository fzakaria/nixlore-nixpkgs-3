From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:43:43 +0000
Message-ID: <22789.rc449947376@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449947376
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -3,10 +3,12 @@
>  , libcap, libtool, libxml2, openssl
>  , enablePython ? config.bind.enablePython or false, python3 ? null
>  , enableSeccomp ? false, libseccomp ? null, buildPackages
> +, enableGSSAPI ? true, kerberos ? null

Nice :+1:
