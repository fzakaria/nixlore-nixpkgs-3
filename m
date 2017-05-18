From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:35:08 +0000
Message-ID: <25610.rc117178015@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117043462@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117043462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117178015
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to start the Keybase service.";
> +      };
> +
> +      package = mkOption {

Sure, I'll remove this param
