From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: 2.6.8 -> 2.6.9
Date: Fri, 14 Jul 2017 01:59:50 +0000
Message-ID: <27278.rc127371363@nixpkgs.nixlore.dev>
In-Reply-To: <27278.rc127161692@nixpkgs.nixlore.dev>
References: <27278@nixpkgs.nixlore.dev> <27278.rc127161692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27278#discussion_r127371363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -100,48 +57,50 @@ stdenv.mkDerivation rec {
> [...]
> +         "--enable-smp"
> +         "--enable-large-ramfile"
> +         "--enable-repeat-speedups"
> +         "--enable-handlers-chaining"
> +         "--enable-trace-linking"
> +         "--enable-configurable-msrs"
> +         "--enable-show-ips"
> +         "--enable-debugger"

Oh, frak! The various options are conflicting. I will fix this.
