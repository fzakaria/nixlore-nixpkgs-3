From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 17:23:13 +0000
Message-ID: <597185.rc4803264550@nixpkgs.nixlore.dev>
In-Reply-To: <597185.patch.8f8fccddd346@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.patch.8f8fccddd346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4803264550
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204172313.Jsss4RjksCERT-_1KJMEb_otRe-tgzzlxM7VaXU0XGo@z>

> diff --git a/pkgs/by-name/re/rex-terminal/package.nix b/pkgs/by-name/re/rex-terminal/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  meta = {
> +    description = "Native terminal emulator and multiplexer client for macOS";
> +    homepage = "https://www.superlogical.com/rex";
> +    changelog = "${finalAttrs.meta.homepage}/changelog";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ _4evy ];
> +    platforms = [ "aarch64-darwin" ];

`lib.platforms.darwin`?
