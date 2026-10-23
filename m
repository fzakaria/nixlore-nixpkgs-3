From: "NONPLAYT" <NONPLAYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riven: init at 1.4.0
Date: Fri, 23 Oct 2026 23:27:13 +0000
Message-ID: <574363.rc4365055484@nixpkgs.nixlore.dev>
In-Reply-To: <574363.rc4349304380@nixpkgs.nixlore.dev>
References: <574363@nixpkgs.nixlore.dev> <574363.rc4349304380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574363#discussion_r4365055484
X-GitHub-Login: NONPLAYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023232713.gL5BvkcUX22CJwLioYLURt2B9lTHxhqEX4hfBVefEsg@z>

> diff --git a/pkgs/by-name/ri/riven/package.nix b/pkgs/by-name/ri/riven/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    description = "Minecraft launcher and modpack toolkit";
> +    longDescription = ''
> +      Riven Launcher is a Minecraft launcher with its own modpack format:
> +      install and update packs by link, author them from the CLI or the
> +      launcher's developer section.
> +    '';
> +    homepage = "https://github.com/BX-Team/Riven";
> +    changelog = "https://github.com/BX-Team/Riven/releases/tag/v${finalAttrs.version}";

Done
