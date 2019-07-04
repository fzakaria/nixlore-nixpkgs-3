From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 04 Jul 2019 16:12:22 +0000
Message-ID: <36274.rc300457134@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173485288@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173485288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r300457134
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #
> +  # services.xserver.displayManager.auto = {
> +  #   enable = true;
> +  #   user = "me";
> +  # };
> +
> +  # If you're in a hurry, you may stop editing your configuration.nix now
> +  # and completely ignore everything below.

+1 to removing the following. Using a separate user to run e.g. firefox sounds like a great idea, but the boilerplate in configuration.nix is not the soapbox from which to broadcast this position. People approaching this file for the first time just want to get NixOS running, which already has enough mind-blowing paradigm shifts to absorb.
