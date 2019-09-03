From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/modules/services/x11/hardware/: add cmt module
Date: Tue, 03 Sep 2019 17:06:33 +0000
Message-ID: <67241.rc320381145@nixpkgs.nixlore.dev>
In-Reply-To: <67241.patch.fa538528043e@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev> <67241.patch.fa538528043e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241#discussion_r320381145
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -0,0 +1,52 @@
> [...]
> +        source = "${pkgs.chromium-xorg-conf}/50-touchpad-cmt-${cfg.models}.conf";
> +      };
> +      "${etcPath}/60-touchpad-cmt-${cfg.models}.conf" = {
> +        source = "${pkgs.chromium-xorg-conf}/60-touchpad-cmt-${cfg.models}.conf";
> +      };
> +    };
> +
> +  assertions = [

Indentation not correct
