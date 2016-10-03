From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 14:12:32 +0000
Message-ID: <19176.rc81557820@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480435@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81557820
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = ''
> +        Configuration Arguments for opentracker
> +        See https://erdgeist.org/arts/software/opentracker/ for all params
> +      '';
> +      default = "";
> +    };
> +
> +    user = mkOption {

It's probably used too much, I suspect it has proliferated mainly because it's seen in existing modules.
