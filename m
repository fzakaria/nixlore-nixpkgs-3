From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.svg-source: init at 1.1.0
Date: Tue, 22 Dec 2026 19:11:27 +0000
Message-ID: <606061.rc5022532279@nixpkgs.nixlore.dev>
In-Reply-To: <606061.rc5022482720@nixpkgs.nixlore.dev>
References: <606061@nixpkgs.nixlore.dev> <606061.rc5022482720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606061#discussion_r5022532279
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=nonnull";
> +
> +  dontWrapQtApps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An SVG source plugin for OBS";

Thanks!
