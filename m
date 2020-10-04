From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 04 Oct 2020 12:06:04 +0000
Message-ID: <84324.rc499239312@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r499239312
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,165 @@
> [...]
> +in {
> +
> +  ###### interface
> +
> +  options = {
> +
> +    services.icecream.daemon = {
> +     enable = mkOption {

Entirely optional, feel free to ignore, but I'm always partial to `mkEnableOption` .
