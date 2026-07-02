From: "sometreee" <sometreee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Thu, 02 Jul 2026 10:50:16 +0000
Message-ID: <533760.rc3512440878@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3512440878
X-GitHub-Login: sometreee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702105016.84VWldzbdjwdLlq3RVAy3tlNW3I18i6EL3cBSj2TDWU@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
> @@ -0,0 +1,388 @@
> [...]
> +                  example = "App <noreply@example.org>";
> +                  description = "Content of the From header.";
> +                };
> +              };
> +
> +              data_url = mkOption {
> +                type = types.str;
> +                default = "${cfg.server.settings.domain}/data/";

```suggestion
                default = "data";
```
