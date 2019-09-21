From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:43:51 +0000
Message-ID: <68604.rc326855820@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326787081@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326787081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855820
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +        default = {};
> +        example = {
> +          "fontSize" = "16";
> +          "fontFamily" = "Fira Code";
> +        };
> +        description = ''
> +          Attribute set of client options for xtermjs.
> +          https://xtermjs.org/docs/api/terminal/interfaces/iterminaloptions/

Done.
