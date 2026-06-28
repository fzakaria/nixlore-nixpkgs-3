From: "sometreee" <sometreee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 28 Jun 2026 18:28:32 +0000
Message-ID: <533760.rc3488344065@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3488344065
X-GitHub-Login: sometreee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260628182832.QyMP6NlMOEKmUGyY56r2i_6a4HZ7LZQTitn0cM0VzsE@z>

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

```suggestion
You can find all of the options in the default config file available [here](https://github.com/liamw1/oxibooru/blob/master/server/config.toml.dist).
```
