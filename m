From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: init at 1.2.1
Date: Wed, 18 Oct 2017 15:58:01 +0000
Message-ID: <30528.rc145460851@nixpkgs.nixlore.dev>
In-Reply-To: <30528.patch.66201d49bb3f@nixpkgs.nixlore.dev>
References: <30528@nixpkgs.nixlore.dev> <30528.patch.66201d49bb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30528#discussion_r145460851
X-GitHub-Login: bjornfor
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

Bikeshed: "Gitea self-hosted Git Service"?
