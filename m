From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:44:21 +0000
Message-ID: <68604.rc326855839@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326788017@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326788017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855839
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +        example = "xterm-256color";
> +        description = "Terminal type to report, default: xterm-256color.";
> +      };
> +
> +      checkOrigin = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Do not allow websocket connection from different origin.";

Done. Copied the blurb straight from the command line help.
