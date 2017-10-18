From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: init at 1.2.1
Date: Wed, 18 Oct 2017 16:28:21 +0000
Message-ID: <30528.rc145469608@nixpkgs.nixlore.dev>
In-Reply-To: <30528.rc145460851@nixpkgs.nixlore.dev>
References: <30528@nixpkgs.nixlore.dev> <30528.rc145460851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30528#discussion_r145469608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -0,0 +1,271 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.gitea = {
> +      description = "gitea (Gitea Service)";

Gitea should be enough according to https://github.com/NixOS/nixpkgs/pull/28851/files#r136598912
