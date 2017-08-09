From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_ssl_cert: init at 1.51.0
Date: Wed, 09 Aug 2017 10:48:01 +0000
Message-ID: <28069.rc132150109@nixpkgs.nixlore.dev>
In-Reply-To: <28069.patch.6fecd014ff30@nixpkgs.nixlore.dev>
References: <28069@nixpkgs.nixlore.dev> <28069.patch.6fecd014ff30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28069#discussion_r132150109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
> @@ -0,0 +1,33 @@
> +{ pkgs, openssl }:
> +#with import <nixpkgs> {};

Should be removed
