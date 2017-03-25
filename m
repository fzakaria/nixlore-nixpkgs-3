From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepalived service: init
Date: Sat, 25 Mar 2017 08:39:19 +0000
Message-ID: <22755.rc108031586@nixpkgs.nixlore.dev>
In-Reply-To: <22755.rc108024103@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev> <22755.rc108024103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755#discussion_r108031586
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +          default = false;
> +          description = ''
> +            Whether to enable the builtin AgentX subagent.
> +          '';
> +        };
> +
> +        socket = mkOption {
> +          type = types.nullOr types.string;

Yup, you're right!
