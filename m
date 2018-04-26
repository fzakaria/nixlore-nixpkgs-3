From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Thu, 26 Apr 2018 10:47:14 +0000
Message-ID: <39099.rc184346260@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc184339334@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc184339334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r184346260
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cfg = config.services.qemuGuest;
> +in {
> +
> +  options.services.qemuGuest = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the dspam spam filter.";

right, I fucked up the merge of the changes from different branches sorry
