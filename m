From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Fri, 20 Apr 2018 01:18:20 +0000
Message-ID: <39099.rc182925253@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182370075@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r182925253
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  ###### interface
> +
> +  options.services.qemu-guest-agent = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the dspam spam filter.";

right, fixed locally
