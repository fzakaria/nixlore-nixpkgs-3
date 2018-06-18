From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 18:05:51 +0000
Message-ID: <42134.rc196172680@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196162518@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196162518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196172680
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,112 @@
> [...]
> +      description = ''
> +        Whether to enable journaldriver to forward journald logs to
> +        Stackdriver Logging.
> +      '';
> +    };
> +
> +    logLevel = mkOption {
> +      type        = types.string;

Fixed!
