From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pfix-srsd: add module
Date: Sun, 17 Sep 2017 09:34:29 +0000
Message-ID: <29452.rc139306093@nixpkgs.nixlore.dev>
In-Reply-To: <29452.patch.0ece5fc50933@nixpkgs.nixlore.dev>
References: <29452@nixpkgs.nixlore.dev> <29452.patch.0ece5fc50933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29452#discussion_r139306093
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/pfix-srsd.nix b/nixos/modules/services/mail/pfix-srsd.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    services.pfix-srsd = {
> +      enable = mkOption {
> +        default = false;
> +        description = "Whether to run the postfix sender rewriting scheme daemon.";
> +      };
> +
> +      domain = mkOption {

Please declare types for the options.
