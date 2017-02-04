From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Redsocks
Date: Sat, 04 Feb 2017 14:30:19 +0000
Message-ID: <22356.rc99467637@nixpkgs.nixlore.dev>
In-Reply-To: <22356.patch.7a32b9669734@nixpkgs.nixlore.dev>
References: <22356@nixpkgs.nixlore.dev> <22356.patch.7a32b9669734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22356#discussion_r99467637
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/redsocks.nix b/nixos/modules/services/networking/redsocks.nix
> @@ -0,0 +1,274 @@
> [...]
> +              - stderr
> +              - file:/path/to/file
> +              - syslog:FACILITY where FACILITY is any of "daemon", "local0",
> +              etc.
> +          '';
> +      };
> +
> +      user = mkOption {

Why does this need to be configurable?
