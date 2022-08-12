From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Fri, 12 Aug 2022 11:32:47 +0000
Message-ID: <84115.rc944376033@nixpkgs.nixlore.dev>
In-Reply-To: <84115.rc862345044@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.rc862345044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r944376033
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,47 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.languageToolHttp;
> +  format = pkgs.formats.toml { };
> +in
> +{
> +  options.services.languageToolHttp = {
> +    enable = mkEnableOption "the LanguagTool http server";

```suggestion
    enable = mkEnableOption "the LanguageTool http server";
```
