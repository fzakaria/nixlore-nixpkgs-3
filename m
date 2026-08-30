From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 01:51:18 +0000
Message-ID: <533760.rc3888202665@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3888202665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830015118.6YU_x8rygsI827oVRcICqXTRRm4FofX4XV8zZUysphw@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.md b/nixos/modules/services/web-apps/oxibooru.md
> @@ -0,0 +1,66 @@
> [...]
> +}
> +```
> +
> +## Extra configuration {#module-services-oxibooru-extra-config}
> +
> +Not all configuration options of the server are available directly in this module, but you can add them in `services.oxibooru.server.settings`.
> +
> +You can find all of the options in the default config file available [here](https://github.com/rr-/szurubooru/blob/master/server/config.yaml.dist).

This is not very helpful. We should just move the link to the option and delete the first sentence.
