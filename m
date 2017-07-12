From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 12 Jul 2017 20:50:43 +0000
Message-ID: <27159.rc127068145@nixpkgs.nixlore.dev>
In-Reply-To: <27159.patch.0c7c421baa25@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.patch.0c7c421baa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127068145
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -105,22 +119,22 @@ let
>      GITLAB_UPLOADS_PATH = "${cfg.statePath}/uploads";
>      GITLAB_LOG_PATH = "${cfg.statePath}/log";
>      GITLAB_SHELL_PATH = "${cfg.packages.gitlab-shell}";
> -    GITLAB_SHELL_CONFIG_PATH = "${cfg.statePath}/shell/config.yml";
> +    GITLAB_SHELL_CONFIG_PATH = "${cfg.statePath}/home/config.yml";

Why the change?
