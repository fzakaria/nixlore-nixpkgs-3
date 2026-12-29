From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: warn about deprecated activation scripts
Date: Tue, 29 Dec 2026 12:13:27 +0000
Message-ID: <557322.rc5085613811@nixpkgs.nixlore.dev>
In-Reply-To: <557322.rc5065884022@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev> <557322.rc5065884022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322#discussion_r5085613811
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
> @@ -0,0 +1,44 @@
> [...]
> +{ config, lib, ... }:
> +
> +let
> +  exemptions = [
> +    "binsh"
> +    "etc"
> +    "modprobe"
> +    "specialfs"

Yeah but I think we need a merge of staging-nixos first still.
